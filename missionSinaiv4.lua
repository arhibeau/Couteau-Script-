
--local Persistance = PWS:New("SandFirev4")
--Persistance:SaveReco()
--Persistance:Init()

local recon = ReconClass:New(Persistance)
recon:Init()

local splash = SplashDamageClass:New()
splash:Init()

local Zeus = ZeusMod:New()
    :Allow()
    :UsePassword('Arhi')
    :Init()

local tacanN = TacanObj:New("Nevatim")
    :SetTacanCode("NEV")
    :SetFrequency(41)
    :SetBand("X")

local tacanM = TacanObj:New("Melez")
    :SetTacanCode("MEL")
    :SetFrequency(43)
    :SetBand("X")

local tacanC = TacanObj:New("Cairo International Airport")
    :SetTacanCode("CIA")
    :SetFrequency(44)
    :SetBand("X")


local tacanCW = TacanObj:New("Cairo West")
    :SetTacanCode("CWT")
    :SetFrequency(45)
    :SetBand("X")

    
local tacanW = TacanObj:New("Wadi al Jandali")
    :SetTacanCode("WAJ")
    :SetFrequency(97)
    :SetBand("X")


local tacanH = TacanObj:New("Hatzerim")
    :SetTacanCode("HZM")
    :SetFrequency(95)
    :SetBand("X")

TacanBase:New()
    :AddTacan(tacanN)
    :AddTacan(tacanM)
    :AddTacan(tacanC)
    :AddTacan(tacanCW)
    :AddTacan(tacanW)
    :AddTacan(tacanH)
    :Init()

local artillery = GroundArtillery:New()
    :AddGroundShootIf("Scud1", "Ramon Airbase")
    :AddGroundShootIf("Scud2", "Ovda")
    :AddGroundShootIf("Scud3", "Melez")
    :SetRandomTime(20,40) -- for test
    :Init()



CaptureAirBase:New()
    :AddGroundControl(artillery)
    :AddbaseToCapture(Capture:New():CaptureBase('Borg El Arab International Airport'):StartTo('Melez'):StartTo('Ben-Gurion'):SetPlane('C-17A'):GroupCapture('cBorj'):SAM('sBorj'))
    :AddbaseToCapture(Capture:New():CaptureBase('Ramon Airbase'):StartTo('Ben-Gurion'):SetPlane('C-17A'):GroupCapture('cRamon'):SAM('sRamon'))
    :AddbaseToCapture(Capture:New():CaptureBase('Ovda'):StartTo('Ben-Gurion'):SetPlane('C-17A'):GroupCapture('cOvda'):SAM('sOvda'))
    :AddbaseToCapture(Capture:New():CaptureBase('Al Mansurah'):StartTo('Melez'):StartTo('Ben-Gurion'):SetPlane('C-17A'):GroupCapture('cMansurah'):SAM('sMansurah'))
    :AddbaseToCapture(Capture:New():CaptureBase('Cairo West'):GroupCapture('cCairoW'):SAM('sCairoW'):StartTo('Cairo International Airport'):StartTo('Melez'):StartTo('Ben-Gurion'))
    :AddbaseToCapture(Capture:New():CaptureBase('Cairo International Airport'):StartTo('Melez'):StartTo('Ben-Gurion'):SetPlane('C-17A'):GroupCapture('cCairoI'):SAM('sCairoI'))
    :AddbaseToCapture(Capture:New():CaptureBase('Fayed'):StartTo('Ben-Gurion'):SetPlane('C-17A'):GroupCapture('cFayed'):SAM('sFayed'))
    :AddbaseToCapture(Capture:New():CaptureBase('Beni Suef'):StartTo('Cairo International Airport'):StartTo('Melez'):SetPlane('C-17A'):GroupCapture('cBeni'):SAM('sBeni'))
    :AddbaseToCapture(Capture:New():CaptureBase('Wadi Abu Rish'):StartTo('Cairo International Airport'):SetPlane('C-17A'):GroupCapture('cWadiAbu'):SAM('sWadiAbu'))
    :AddbaseToCapture(Capture:New():CaptureBase('Al Bahr al Ahmar'):StartTo('Sharm El Sheikh International Airport'):StartTo('Melez'):StartTo('Ben-Gurion'):SetPlane('C-17A'):GroupCapture('cBahr'):SAM('sBahr'))
    :AddbaseToCapture(Capture:New():CaptureBase('Hurghada International Airport'):StartTo('Sharm El Sheikh International Airport'):StartTo('Melez'):StartTo('Ben-Gurion'):SetPlane('C-17A'):GroupCapture('cHurghada'):SAM('sHurghada'))
    :AddbaseToCapture(Capture:New():CaptureBase('Sharm El Sheikh International Airport'):StartTo('Ben-Gurion'):SetPlane('C-17A'):GroupCapture('cSharm'):SAM('sSharm'))
    :AddbaseToCapture(Capture:New():CaptureBase('Melez'):StartTo('Ben-Gurion'):SetPlane('C-17A'):GroupCapture('cMelez'):SAM('sMelez'))
    :AddbaseToCapture(Capture:New():CaptureBase('Ramon International Airport'):StartTo('Ben-Gurion'):SetPlane('C-17A'):GroupCapture('cRamonI'):SAM('sRamonI'))

    :AddbaseToCapture(Capture:New():CaptureBase('Abu Rudeis'):GroupCapture('cRudeis'))
    :AddbaseToCapture(Capture:New():CaptureBase('St Catherine'):GroupCapture('cCatherine'))
    :AddbaseToCapture(Capture:New():CaptureBase('Bir Hasanah'):GroupCapture('cHasanah'))
    :AddbaseToCapture(Capture:New():CaptureBase('Difarsuwar Airfield'):GroupCapture('cDifarsuwar'))
    :AddbaseToCapture(Capture:New():CaptureBase('Al Ismailiyah'):GroupCapture('cIsmailiyah'))
    :AddbaseToCapture(Capture:New():CaptureBase('Abu Suwayr'):GroupCapture('cSuwayr'))
    :AddbaseToCapture(Capture:New():CaptureBase('As Salihiyah'):GroupCapture('cSalihiyah'))
    :AddbaseToCapture(Capture:New():CaptureBase('AzZaqaziq'):GroupCapture('cAzZaqaziq'))
    :AddbaseToCapture(Capture:New():CaptureBase('Kibrit Air Base'):GroupCapture('cKibrit'))
    :AddbaseToCapture(Capture:New():CaptureBase('Wadi al Jandali'):GroupCapture('cWadi'))
    :AddbaseToCapture(Capture:New():CaptureBase('Bilbeis Air Base'):GroupCapture('cBilbeis'))
    :AddbaseToCapture(Capture:New():CaptureBase('Inshas Airbase'):GroupCapture('cInshas'))
    :AddbaseToCapture(Capture:New():CaptureBase('El Arish'):GroupCapture('cArish'))
    :AddbaseToCapture(Capture:New():CaptureBase('El Gora'):GroupCapture('cGora'))
    :AddbaseToCapture(Capture:New():CaptureBase('Al Rahmaniyah Air Base'):GroupCapture('cRahmaniyah'))
    :AddbaseToCapture(Capture:New():CaptureBase('Birma Air Base'):GroupCapture('cBirma'))
    :AddbaseToCapture(Capture:New():CaptureBase('Jiyanklis Air Base'):GroupCapture('cJiyanklis'))
    :AddbaseToCapture(Capture:New():CaptureBase('Gebel El Basur Air Base'):GroupCapture('cGebel'))
    :AddbaseToCapture(Capture:New():CaptureBase('El Minya'):GroupCapture('cMinya'))
	:AddbaseToCapture(Capture:New():CaptureBase('Kom Awshim'):GroupCapture('cKom'))

    :Init()






local baseAndZoneMap = {
    ["Israel"] = {
        "Ovda",
        "Ramon Airbase",
        "Ramon International Airport"
    },
    ["Est Egypte"] = {
        "Abu Rudeis", 
        "Melez", 
        "St Catherine", 
        "Sharm El Sheikh International Airport"
    },
    ["Ouest Egypte"] = {
        "Al Mansurah", 
        "Cairo West", 
        "Cairo International Airport",
        "Fayed", 
        "Wadi Abu Rish"
    }
}

local MQ9 = Reaper:New()
    :SetZones(baseAndZoneMap)
    :SetStartFrequency(251)
    :Init()

local MQ9Auto = Reaper:New()
    :SetZones(baseAndZoneMap)
    :SetStartFrequency(40)
    :NumberMax(5)
    :SetStartLaserCode(1681)
    :Smoke('red')
    :SetToT(30)
    :SetAutoLase()
    :Init()



local GANProgression = {--280
    IAprogression:New():SetPosition("PAZone"):SetPattern(80, 30,300):StartPatternAt(4), 
}

local AwacsProgression = {
    IAprogression:New():SetBases({"Melez", "Abu Rudeis","St Catherine"}):SetPosition("AwacsZoneCenter"):SetPatternRaceTrack(50, 150),
    IAprogression:New():SetBases({"Ovda", "Nevatim","Ramon Airbase"}):SetPosition("AwacsZoneSud"):SetPatternRaceTrack(50, 150),
    IAprogression:New():SetPosition("AwacsZoneNord"):SetPatternRaceTrack(50),
}

local tankers1Progression = {
    IAprogression:New():SetBases({"Cairo International Airport"}):SetPosition("KCOuest"):SetPatternRaceTrack(50, 160):SetTakeOff("Cairo International Airport"),
    IAprogression:New():SetBases({"Melez", "Abu Rudeis","St Catherine"}):SetPosition("KCSud"):SetPatternRaceTrack(50, 160),
    IAprogression:New():SetPosition("KCNord"):SetPatternRaceTrack(50, 106),
}


local tankersStart2 = {
    IAprogression:New():SetBases({"St Catherine","Abu Rudeis"}):SetPosition("KC2-sud"):SetPatternRaceTrack(50, 73)
}


local redtankersAwacs = {
    IAprogression:New():SetPosition("RED"):SetPatternRaceTrack(50, 0)
}






local awacs1 = AwacsIA:New()
    :SetFrequency(280)
    :SetCallSignName("Darkstar")
    :SetCallSignGroup(1)
    :SetTakeOffFrom("Ben-Gurion")
    :SetProgression(AwacsProgression)




local tanker1 = TankerIA:New()
    :SetPlane("KC135")
    :SetAltitude(20000)
    :SetKnot(450)
    :SetFrequency(230)
    :SetTacan(TacanObj:New():SetTacanCode("KC1"):SetFrequency(30):SetBand("Y"))
    :SetCallSignName("Shell")
    :SetCallSignGroup(1)
    :SetTakeOffFrom("Ben-Gurion")
    :SetProgression(tankers1Progression)

local tanker2 = TankerIA:New()
    :SetPlane("KC135MPRS")
    :SetAltitude(18000)
    :SetKnot(420)
    :SetFrequency(233)
    :SetTacan(TacanObj:New():SetTacanCode("KCM"):SetFrequency(33):SetBand("Y"))
    :SetCallSignName("Texaco")
    :SetCallSignGroup(1)
    :SetTakeOffFrom("Ben-Gurion")
    :SetProgression(tankers1Progression)


local tanker3 = TankerIA:New()
    :SetPlane("KC135")
    :SetAltitude(20000)
    :SetKnot(450)
    :SetFrequency(231)
    :SetTacan(TacanObj:New():SetTacanCode("KC2"):SetFrequency(31):SetBand("Y"))
    :SetCallSignName("Shell")
    :SetCallSignGroup(2)
    :SetTakeOffFrom("Ben-Gurion")
    :SetProgression(tankersStart2)

local tanker4 = TankerIA:New()
    :SetPlane("KC135MPRS")
    :SetAltitude(18000)
    :SetKnot(420)
    :SetFrequency(234)
    :SetTacan(TacanObj:New():SetTacanCode("KM2"):SetFrequency(34):SetBand("Y"))
    :SetCallSignName("Texaco")
    :SetCallSignGroup(2)
    :SetTakeOffFrom("Ben-Gurion")
    :SetProgression(tankersStart2)

local S3B = TankerIA:New()
    :SetPlane("S-3B Tanker")
    :SetAltitude(8000)
    :SetKnot(400)
    :SetFrequency(263)
    :SetTacan(TacanObj:New():SetTacanCode("S3B"):SetFrequency(63):SetBand("Y"))
    :SetCallSignName("Arco")
    :SetCallSignGroup(1)
    :SetTakeOffFrom("Stennis")

local awacsRed = AwacsIA:New()
    :SetFrequency(279)
    :SetCallSignName("Overlord")
    :SetCallSignGroup(1)
    :SetTakeOffFrom("Cairo International Airport")
    :SetCoalition(coalition.side.RED)
    :SetProgression(redtankersAwacs)

local tankerRed1 = TankerIA:New()
    :SetPlane("KC135")
    :SetAltitude(20000)
    :SetKnot(450)
    :SetFrequency(231.5)
    :SetTacan(TacanObj:New():SetTacanCode("KC2"):SetFrequency(32):SetBand("Y"))
    :SetCallSignName("Shell")
    :SetCallSignGroup(3)
    :SetTakeOffFrom("Cairo International Airport")
    :SetCoalition(coalition.side.RED)
    :SetProgression(redtankersAwacs)

local tankerRed2 = TankerIA:New()
    :SetPlane("KC135MPRS")
    :SetAltitude(18000)
    :SetKnot(420)
    :SetFrequency(234.5)
    :SetTacan(TacanObj:New():SetTacanCode("KM2"):SetFrequency(35):SetBand("Y"))
    :SetCallSignName("Texaco")
    :SetCallSignGroup(3)
    :SetTakeOffFrom("Cairo International Airport")
    :SetCoalition(coalition.side.RED)
    :SetProgression(redtankersAwacs)




local gan = IAGAN:New()
    :SetGroupName("Groupe aeronaval")
    :AddShip(IAShip:New():SetName("Tarawa"):SetFrequency(226.5):SetTacan(TacanObj:New():SetTacanCode("TAW"):SetFrequency(26):SetBand("X")):SetICLS(5))
    :AddShip(IAShip:New():SetName("Lincoln"):SetFrequency(227.5):SetTacan(TacanObj:New():SetTacanCode("LNC"):SetFrequency(27):SetBand("X")):SetLink4(336):SetICLS(10))
    :AddShip(IAShip:New():SetName("Stennis"):SetFrequency(228.5):SetTacan(TacanObj:New():SetTacanCode("STN"):SetFrequency(28):SetBand("X")):SetLink4(346):SetICLS(15))
    :AddShip(IAShip:New():SetName("Washington"):SetFrequency(229.5):SetTacan(TacanObj:New():SetTacanCode("WAS"):SetFrequency(29):SetBand("X")):SetLink4(356):SetICLS(20))
    :SetProgression(GANProgression)
    :AddS3B(S3B)
	:SetSpeed(20)
	:SetInvisible(true)
    :Init()

local tomahawk = IATomahawk:New("Groupe aeronaval")
    :SetMissileMax(10)
    :SetDelay(30) --in min
    :SetTimeBetweenFire(5) --in s


local bombing = IABombing:New({
    takeOffFrom = "Ben-Gurion"
}) 

local blueCAP = BluePlanes:New():SetModel('F-15C', 'moderne'):SetNumber(2):SetTakeOff({'Sde Dov'}):SetMenu(baseAndZoneMap)


local IA = IABlue:New(Persistance)
    :SetTankers({tanker1, tanker2, tanker3, tanker4, tankerRed1, tankerRed2  })
    :SetAwacs({awacs1, awacsRed})
    :SetZones(baseAndZoneMap)
    :AllowedCruise(tomahawk) 
    :AllowedSatReco()
    :ShowTrainingZone("Training target-4")
    :AllowedBombing(bombing)
    :SetPA({gan})
    :SetBlueCAP(blueCAP)
    :Init()
    


local SyAAFAirForceCAP = {
    --"JF-17", 
	  "Su-27",
    --"Su-30",
    --"Su-30",
    --"Su-33",
    --"MiG-31",
    --"MiG-31",
    --"MiG-29A",
    --"MiG-29S", 
    --"MiG-29S",    
    --"MiG-29S", 
    --"MiG-29A",
    --"JF-17",
    --"JF-17",
    --"MiG-21Bis",
}


local SyAAFAirForcePACAP = {
    "Su-33"
}




AutoCAP:New()
    :InitCarrier("Admiral Kuznetsov")
    :InitAirForce(SyAAFAirForceCAP)
    :InitCarrierAirForce(SyAAFAirForcePACAP)
    :SetRatioBlueRed(3) -- N blue for 1 GROUP red
    :SetMaxGroup(4)
    :AddToExclude('Difarsuwar Airfield')
    :AllowTargetHeli()
    :Init()



local captureGroundBases = RedConvoiRecapture:New()
    :AddRedGroundCaptureBase({start = "El Arish", destination = "El Gora"})
    :AddRedGroundCaptureBase({start = "Bir Hasanah", destination = "Melez"})
    :AddRedGroundCaptureBase({start = "Fayed", destination = "Kibrit Air Base"})
    :AddRedGroundCaptureBase({start = "Fayed", destination = "Al Ismailiyah"})
    :AddRedGroundCaptureBase({start = "Cairo International Airport", destination = "Wadi al Jandali"})



RedIA:New() 
    :SetHQs({'Cairo International Airport'})
    :SetRandomTime(30,45)
    :AllowHeliLogisticManpad() 
    :AllowBomber() 
    :AllowAirRecapture()
    :AllowGroundRedRecapture(captureGroundBases)
    :AirbasesTargets({"Melez", "Ramon Airbase", "Ovda", "Fayed", "Al Mansurah", "El Arish" })
    :RedGroundCaptureGroup({"unArmored","armored","scout","zu","zu","sa9", "sa9","heavy", "heavy"})
    :SetAutoMessage()
    :AllowHumainRed()
    :Init()

Menu:New()
    :AddMQ9(MQ9)
    :AddAutoMQ9(MQ9Auto)
    :AddIA(IA)
    :AddFrequences()
    :Init()


BuildingControl:New()
    :AddBuildingAction({
        zones = {"gas_water_cooling_01", "gas_administration_01"}, 
        message = "Centrale détruite, site SAM SA2/SA10 sur Melez inactifs", 
        type = {"ground"}, 
        groundGroup = {"SA2Melez", "SA10Melez" }
    })
    :Init()



CaptureFARP:New()
    :AddFARP(
        FARPUnit:New():SetBaseName('Berlin-',8):SetBaseName('London-',8):SetBaseLink('Ramon Airbase'):SetSAM('farpSAM'):SetSAM('farpSAMLondon')
    )
    :AddFARP(
        FARPUnit:New():SetBaseName('Madrid-',8):SetBaseLink('Ramon International Airport'):SetSAM('farpSAM-Madrid')
    )
    :Init()


Mission:New():AllowBlockSlot(50):Init()  
