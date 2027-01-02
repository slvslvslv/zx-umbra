; ============================================================================
;  In the station (bank 6): market, shipyard, star map under a live view
; ============================================================================
PG_MAIN     EQU 0
PG_MARKET   EQU 1
PG_YARD     EQU 2
PG_MAP      EQU 3
IT_BACK     EQU 6               ; last item of the pages with six lines
UI_BAR      EQU #4F             ; white on blue
UI_ITEM     EQU #45
UI_PICK     EQU #70             ; black on yellow
UI_INFO     EQU #46
UI_FAR      EQU #42

dockScene:
        ld a,GMAX
        ld (shield),a
        xor a
        ld (viewFlags),a
        ld (heat),a
        ld (page),a
        ld (sel),a
        call outside
        call drawPage
        ld hl,stDocked
        ld (state),hl
        ret

; the station from outside, its planet behind it
outside:
        ld a,(sysNo)
        call loadSystem
        xor a
        call arrange
        call clearSpace
        ld hl,dStation
        ld de,OBJS
        call describe
        ld hl,.pose
        ld de,OBJS+O_POS
        ld bc,6
        ldir
        ld de,OBJS+O_NOSE
        ld c,6
        ldir
        ld de,OBJS+O_UP
        ld c,6
        ldir
        ld de,OBJS+O_DU
        ld c,6
        ldir
        ld a,1
        ld (OBJS+O_FIXED),a
        ld a,44
        jp planetSize
.pose:  DW -2050,160,8500
        DW 8900,3300,-13040     ; nose, up and right: a right-angled tripod
        DW -1810,15740,2750
        DW -13310,0,-9090

; ---------------------------------------------------------------- one picture
stDocked:
        call readInput
        ld a,(stX)              ; the stick belongs to the menu
        ld (stickX),a
        ld a,(stY)
        ld (stickY),a
        xor a                   ; the view stands still, so does the planet: more time for the station
        ld (stX),a
        ld (stY),a
        ld hl,picNo
        inc (hl)
        call menuKeys
        or a
        ret z
        ld c,a                  ; bits: up, down, left, right, fire
        push bc
        ld a,SFX_CLICK
        call sfx
        pop bc
        ld a,(sel)
        ld b,a                  ; B = old item
        bit 0,c
        jr z,.nu
        dec a
        jp p,.moved
        call lastItem
        jr .moved
.nu:    bit 1,c
        jr z,action
        call lastItem
        cp b
        ld a,0
        jr z,.moved
        ld a,b
        inc a
.moved: ld (sel),a
        ld a,b
        call drawItem           ; the old one, now dark
        ld a,(sel)
        call drawItem
        ld a,(page)
        cp PG_MAP
        jp z,mapView
        ret
lastItem:                       ; A = number of the last item of this page
        ld a,(page)
        or a
        ld a,3
        ret z
        ld a,IT_BACK
        ret

; C = left, right or fire on the item
action: ld a,(page)
        or a
        jr z,.main
        ld a,(sel)
        cp IT_BACK
        jr z,.back
        ld a,(page)
        dec a
        jp z,trade
        dec a
        jp z,buyPart
        ; ---- star map: fire sets the course
        bit 4,c
        ret z
        ld a,(sel)
        call setCourse
        ld a,SFX_POD
        call sfx
.back:  bit 3,c
        ret nz
        ld a,(page)             ; back to the first page
        ld b,a
        xor a
        ld (page),a
        ld a,b
        ld (sel),a
        cp PG_MAP
        call z,outside
        jp drawPage
.main:  bit 4,c
        ret z
        ld a,(sel)
        or a
        jr nz,.page
        ld a,LV_GO
        ld (leave),a
        ret
.page:  ld (page),a
        xor a
        ld (sel),a
        call drawPage
        ld a,(page)
        cp PG_MAP
        jp z,mapView
        ret

; ---------------------------------------------------------------- stick -> menu steps with repetition
menuKeys:
        ld c,0
        ld a,(stickY)
        cp 128
        jr nc,.d
        cp 26
        jr c,.x
        set 0,c
        jr .x
.d:     cp -26
        jr nc,.x
        set 1,c
.x:     ld a,(stickX)
        cp 128
        jr nc,.l
        cp 34
        jr c,.f
        set 3,c
        jr .f
.l:     cp -34
        jr nc,.f
        set 2,c
.f:     ld a,(btnNew)
        and 1<<BT_FIRE
        jr z,.nof
        ld a,1<<4
        ret
.nof:   ld hl,keyLast
        ld a,c
        cp (hl)
        ld (hl),a
        inc hl                  ; keyTime
        jr nz,.new
        or a
        ret z
        ld a,(dt)
        ld b,a
        ld a,(hl)
        sub b
        ld (hl),a
        ld a,0
        ret nc
        ld (hl),6
        ld a,c
        ret
.new:   ld (hl),20
        ld a,c
        ret

; ---------------------------------------------------------------- the pages
drawPage:
        call newLine
        ld a,(page)
        or a
        jr nz,.t
        call sysName
        ld a,1
        call inLine
        ld hl,tDocked
        call copyStr
        jr .bar
.t:     dec a
        ld hl,tMarket
        jr z,.tt
        dec a
        ld hl,tYard
        jr z,.tt
        ld hl,tMap
        xor a
        call inLine
        ld a,(fuel)
        ld de,LINEBUF+23
        call putTenths
        jr .bar
.tt:    xor a
        call inLine
.bar:   ld a,PANEL
        ld c,UI_BAR
        call showLine
        xor a
.i:     push af
        call drawItem
        pop af
        inc a
        cp 7
        jr c,.i
        ret

; item A of the page: 0..5 = lines 17..22, 6 = the last line
drawItem:
        ld (item),a
        cp IT_BACK
        jp z,.last
        call newLine
        ld a,(page)
        or a
        jr z,.main
        dec a
        jp z,.market
        dec a
        jp z,.yard
        ; ---- star map: name, distance, economy, risk
        ld a,(item)
        call nearPtr
        ld a,(course)
        cp (hl)
        ld a,(hl)
        jr nz,.nc
        ld a,'>'
        ld (LINEBUF),a
        ld a,(hl)
.nc:    inc hl
        ld c,(hl)               ; distance
        push bc
        push af
        call nameOf
        ld a,1
        call inLine
        pop af
        call sysPtr
        ld a,(ix+SY_ECO)
        ld hl,economies
        call word
        ld a,15
        call inLine
        ld a,(ix+SY_DANGER)
        ld hl,risks
        call word
        ld a,25
        call inLine
        pop bc
        ld a,c
        push bc
        ld de,LINEBUF+11
        call putTenths
        pop bc
        ld a,(fuel)
        cp c
        ld c,UI_ITEM
        jp nc,.show
        ld c,UI_FAR             ; too far for this tank
        jp .show
.main:  ld a,(item)
        cp 4
        jr z,.rating
        jr nc,.way
        ld hl,tMenu
        call word
        ld a,2
        call inLine
        ld c,UI_ITEM
        jp .show
.rating:
        ld hl,tRating
        ld a,2
        call inLine
        call rank
        ld a,9
        call inLine
        ld hl,tKills
        ld a,18
        call inLine
        ld hl,(kills)
        ld a,24
        call at
        call putNum
        ld c,UI_INFO
        jp .show
.way:   ld hl,tCourse
        ld a,2
        call inLine
        ld a,(course)
        inc a
        ld hl,tNone
        jr z,.wn
        dec a
        call nameOf
.wn:    ld a,9
        call inLine
        ld a,(course)
        inc a
        ld c,UI_INFO
        jp z,.show
        ld a,(courseLy)
        ld de,LINEBUF+18
        call putTenths
        ex de,hl
        inc hl
        ld (hl),'L'
        inc hl
        ld (hl),'Y'
        ld c,UI_INFO
        jp .show
.market:
        ld a,(item)
        call goodPtr
        ld a,1
        call inLine
        ld a,(item)
        call pricePtr
        ld a,(hl)
        inc hl
        ld h,(hl)
        ld l,a
        ld a,11
        call at
        call putNum
        ld a,(item)
        ld e,a
        ld d,0
        ld hl,hold
        add hl,de
        ld l,(hl)
        ld h,0
        ld a,l
        or a
        ld c,UI_ITEM
        jp z,.show
        ld a,17
        call at
        call putNum
        ld c,#47
        jp .show
.yard:  ld a,(item)
        ld hl,tYardItems
        call word
        ld a,1
        call inLine
        ld a,(item)
        call partPrice
        jr c,.max
        push af
        ld a,(item)
        cp 3
        jr c,.nolv
        cp 5
        jr nc,.nolv
        pop af
        push af
        push hl
        add a,'2'               ; the mark on offer
        ld hl,LINEBUF+9
        ld c,a
        ld a,(item)
        cp 3
        jr z,.lv
        inc hl
.lv:    ld (hl),c
        pop hl
.nolv:  pop af
        ld a,h
        or l
        jr z,.max
        ld a,16
        call at
        call putNum
        ld c,UI_ITEM
        jr .show
.max:   ld hl,tMax
        ld a,16
        call inLine
        ld c,#05                ; (not the green of the radar: beamOut looks for that)
.show:  ld a,(sel)              ; C = colour unless it is the chosen one
        ld b,a
        ld a,(item)
        cp b
        jr nz,.dark
        ld c,UI_PICK
.dark:  add a,PANEL+1
        jp showLine
        ; ---- credits, cargo, BACK
.last:  call newLine
        ld hl,tCredits
        xor a
        call inLine
        ld hl,(credits)
        ld a,8
        call at
        call putNum
        ld hl,tCargo
        ld a,15
        call inLine
        call cargoSum
        ld c,a
        ld a,21
        call at
        call putCargo
        ld a,PANEL+7
        ld c,UI_INFO
        call showLine
        ld a,(page)
        or a
        ret z
        ld c,UI_ITEM
        ld a,(sel)
        cp IT_BACK
        jr nz,.b
        ld c,UI_PICK
.b:     ld hl,tBack
        ld de,(PANEL+7)*256+28
        jp printAt

rank:   ld hl,rankAt            ; -> HL = our rating
        ld de,(kills)
        ld a,d
        or a
        ld a,e
        jr z,.k
        ld a,255                ; counts above 255 also reach the top rating
.k:     ld bc,RANK_STEPS*256    ; B = thresholds left, C = rating
.l:     cp (hl)
        jr c,.f
        inc hl
        inc c
        djnz .l
.f:     ld a,c
        ld hl,ranks
        jp word

; ---------------------------------------------------------------- star map: the planet of the item
mapView:
        xor a
        ld (OBJS+O_TYPE),a
        ld a,(sel)
        cp IT_BACK
        jr nz,.n
        ld a,(sysNo)
        jr .s
.n:     call nearPtr
        ld a,(hl)
.s:     call sysPtr
        call loadPlanet
        ld hl,.pos
        ld de,SB_PLANET+SB_POS
        ld bc,6
        ldir
        ld a,46
        jp planetSize
.pos:   DW 0,0,16128

; ---------------------------------------------------------------- market
pricePtr:                       ; A = 0..5 -> HL
        add a,a
        ld e,a
        ld d,0
        ld hl,prices
        add hl,de
        ret
; C: left = sell, right or fire = buy
trade:  ld a,(sel)
        call pricePtr
        ld e,(hl)
        inc hl
        ld d,(hl)               ; DE = price
        ld a,(sel)
        push de
        ld e,a
        ld d,0
        ld hl,hold
        add hl,de
        pop de
        bit 2,c
        jr nz,.sell
        push hl
        call cargoSum
        ld hl,holdMax
        cp (hl)
        pop hl
        jr nc,.no
        push hl
        ld hl,(credits)
        or a
        sbc hl,de
        jr c,.no1
        ld (credits),hl
        pop hl
        inc (hl)
.done:  ld a,SFX_POD
        call sfx
        ld a,(sel)
        call drawItem
        ld a,IT_BACK
        jp drawItem
.sell:  ld a,(hl)
        or a
        jr z,.no
        dec (hl)
        ld hl,(credits)
        add hl,de
        jr nc,.c
        ld hl,65535
.c:     ld (credits),hl
        jr .done
.no1:   pop hl
.no:    ld a,SFX_NO
        jp sfx

; prices of system (sysNo): base + economy + a bit of luck
newPrices:
        ld a,(sysNo)
        call sysPtr
        ld a,(ix+SY_ECO)
        ld (.eco+1),a
        ld ix,goodsTab
        ld hl,prices
        ld b,6
.g:     push bc
        push hl
        call rnd
        ld c,a
        ld a,(ix+9)             ; expensive goods vary more
        ld b,15
        cp 100
        jr nc,.w
        ld b,3
.w:     ld a,c
        and b
        ld e,a
        srl b
        sub b
        ld e,a
        rla
        sbc a,a
        ld d,a                  ; DE = luck
        push ix
        pop hl
        ld bc,10
        add hl,bc
.eco:   ld c,0
        add hl,bc
        ld a,(hl)
        ld l,a
        rla
        sbc a,a
        ld h,a
        add hl,de
        ld e,(ix+9)
        ld d,0
        add hl,de
        ex de,hl
        pop hl
        ld (hl),e
        inc hl
        ld (hl),d
        inc hl
        ld bc,GOODS_SIZE
        add ix,bc
        pop bc
        djnz .g
        ret

; ---------------------------------------------------------------- shipyard
; A = item -> HL = price (0 = nothing to do), carry = there is no more; A = level we have - 1
partPrice:
        or a
        jr nz,.n0
        ld a,(hull)             ; 3 per point
        sub GMAX
        neg
        ld l,a
        ld h,0
        ld d,h
        ld e,l
        add hl,hl
        add hl,de
        or a
        ret
.n0:    dec a
        jr nz,.n1
        ld a,(fuel)             ; 1 per 0.1 light years
        sub FUELMAX
        neg
        ld l,a
        ld h,0
        or a
        ret
.n1:    dec a
        jr nz,.n2
        ld a,(missiles)
        cp MISSMAX
        ccf
        ret c
        ld hl,80
        ret
.n2:    dec a
        jr nz,.n3
        ld a,(laser)
        ld hl,.lasers
        jr .lev
.n3:    dec a
        jr nz,.n4
        ld a,(shieldLv)
        ld hl,.shields
.lev:   dec a
        cp 2
        ccf
        ret c
        ld c,a
        add a,a
        ld e,a
        ld d,0
        add hl,de
        ld a,(hl)
        inc hl
        ld h,(hl)
        ld l,a
        ld a,c
        or a
        ret
.n4:    ld a,(holdMax)          ; 8, 16, 24
        rrca
        rrca
        rrca
        ld hl,.bays
        jr .lev
.lasers:  DW 900,2600
.shields: DW 800,2400
.bays:    DW 700,1600

buyPart:
        ld a,(sel)
        call partPrice
        jr c,.no
        ld a,h
        or l
        jr z,.no
        ex de,hl
        ld hl,(credits)
        or a
        sbc hl,de
        jr c,.no
        ld (credits),hl
        ld a,(sel)
        or a
        jr nz,.p1
        ld a,GMAX
        ld (hull),a
        jr .done
.p1:    dec a
        jr nz,.p2
        ld a,FUELMAX
        ld (fuel),a
        jr .done
.p2:    dec a
        ld hl,missiles
        jr z,.inc
        dec a
        ld hl,laser
        jr z,.inc
        dec a
        ld hl,shieldLv
        jr z,.inc
        ld hl,holdMax
        ld a,(hl)
        add a,8
        ld (hl),a
        jr .done
.inc:   inc (hl)
.done:  ld a,SFX_POD
        call sfx
        ld a,(sel)
        call drawItem
        ld a,IT_BACK
        jp drawItem
.no:    ld a,SFX_NO
        jp sfx

; ---------------------------------------------------------------- game over, below the last fires
overPage:
        call clearPanel
        ld hl,tOver
        call centred
        ld a,17
        ld c,#42
        call showLine
        call newLine
        ld hl,tRating
        ld a,8
        call inLine
        call rank
        ld a,17
        call inLine
        ld a,19
        ld c,UI_INFO
        call showLine
        call newLine
        ld hl,tKills
        ld a,8
        call inLine
        ld hl,(kills)
        ld a,17
        call at
        call putNum
        ld a,20
        ld c,UI_INFO
        call showLine
        call newLine
        ld hl,tCredits
        ld a,8
        call inLine
        ld hl,(credits)
        ld a,17
        call at
        call putNum
        ld a,21
        ld c,UI_INFO
        call showLine
        ld hl,tFire
        call centred
        ld a,23
        ld c,#45
        jp showLine
