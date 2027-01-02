; ============================================================================
;  Words (bank 6). Letters 32..95 of our own font
; ============================================================================
mAliens:    DB "ALIEN VESSELS! FIGHT!",0
mPirates:   DB "PIRATES ATTACKING!",0
mTrader:    DB "TRADER IN SIGHT",0
mPolice:    DB "POLICE PATROL",0
mRocks:     DB "ASTEROIDS AHEAD",0
mLocked:    DB "ENEMY NEAR: DRIVE LOCKED",0
mHot:       DB "LASERS OVERHEATED",0
mHold:      DB "DO NOT SHOOT THE STATION",0
mDown:      DB " DOWN! +",0
mHull:      DB "WARNING: HULL CRITICAL",0
mScoop:     DB "PICKED UP ",0
mFull:      DB "CARGO BAY IS FULL",0
mNoMiss:    DB "NO ROCKETS LEFT",0
mNoTgt:     DB "NO TARGET",0
mMissile:   DB "ROCKET AWAY",0
mStation:   DB "STATION AHEAD: FLY IN",0
mNoCourse:  DB "SET COURSE AT A STATION",0
mNoFuel:    DB "NOT ENOUGH FUEL",0
mJump:      DB "HYPERSPACE IN 3..2..1..",0
mLaunch:    DB "GOOD LUCK, COMMANDER",0
mFirst:     DB "PRESS JUMP TO TRAVEL",0
mDocking:   DB "DOCKING COMPUTER ACTIVE",0
mWelcome:   DB "ARRIVED AT ",0
mClear:     DB "PATH IS CLEAR: USE BOOST",0
mLost:      DB "SHIP DESTROYED",0

names:      DB "KESTREL",0,"LANCER",0,"HAULER",0,"SHADE",0,"ASTEROID",0,"CARGO POD",0,"STATION",0
economies:  DB "FARMING",0,"MINING",0,"INDUSTRY",0,"HIGH TECH",0
risks:      DB "SAFE",0,"RISKY",0,"HOSTILE",0,"DEADLY",0
ranks:      DB "ROOKIE",0,"CADET",0,"PILOT",0,"HUNTER",0,"ACE",0,"VETERAN",0,"LEGEND",0
rankAt:     DB 3,10,25,50,100,200
RANK_STEPS EQU $-rankAt

tFire:      DB "PRESS FIRE",0
tMenu:      DB "LAUNCH",0,"MARKET",0,"SHIPYARD",0,"STAR MAP",0
tDocked:    DB " STATION",0
tRating:    DB "RATING",0
tKills:     DB "KILLS",0
tCredits:   DB "CREDITS",0
tCargo:     DB "CARGO",0
tCourse:    DB "COURSE",0
tNone:      DB "NOT SET",0
tBack:      DB "BACK",0
tMarket:    DB " MARKET    PRICE HOLD  SELL<>BUY",0
tYard:      DB " SHIPYARD   PRICE",0
tMap:       DB " STAR MAP  LY     FUEL",0
tYardItems: DB "REPAIR HULL",0,"REFUEL",0,"ROCKET",0,"LASER MK",0,"SHIELD MK",0,"CARGO BAY +8",0
tMax:       DB "MAX",0
tOver:      DB "GAME OVER",0

