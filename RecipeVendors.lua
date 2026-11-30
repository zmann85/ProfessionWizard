local _, ns = ...

-- Who sells each vendor recipe in WoW Forever, keyed by the spell the recipe teaches.
-- Each entry is { Alliance, Horde, neutral } as indexes into ns.RECIPE_VENDOR_NAMES.
-- From timesaver.gg's WoW Forever profession guides (30 Nov 2026).

ns.RECIPE_VENDOR_NAMES = {
  "Kendor Kabonka, Stormwind City", -- 1
  "Keena, Arathi Highlands", -- 2
  "Ulthaan, Ashenvale", -- 3
  "Zargh, The Barrens", -- 4
  "Montarr, Thousand Needles", -- 5
  "Bliztik, Duskwood", -- 6
  "Bro'kin, Alterac Mountains", -- 7
  "Kaita Deepforge, Stormwind City", -- 8
  "Sumi, Orgrimmar", -- 9
  "Jannos Ironwill, Arathi Highlands", -- 10
  "Muuran, Desolace", -- 11
  "Zarena Cromwind, Stranglethorn Vale", -- 12
  "Vharr, Stranglethorn Vale", -- 13
  "Jaquilina Dramet, Stranglethorn Vale", -- 14
  "Krinkle Goodsteel, Tanaris", -- 15
  "Wenna Silkbeard, Wetlands", -- 16
  "George Candarte, Hillsbrad Foothills", -- 17
  "Rikqiz, Stranglethorn Vale", -- 18
  "Kireena, Desolace", -- 19
  "Xizk Goodstitch, Stranglethorn Vale", -- 20
  "Micha Yance, Hillsbrad Foothills", -- 21
  "Ghok'kah, Dustwallow Marsh", -- 22
  "Danielle Zipstitch, Duskwood", -- 23
  "Sheri Zipstitch, Duskwood", -- 24
  "Mallen Swain, Hillsbrad Foothills", -- 25
  "Narkk, Stranglethorn Vale", -- 26
  "Fradd Swiftgear, Wetlands", -- 27
  "Jinky Twizzlefixxit, Thousand Needles", -- 28
  "Namdo Bizzfizzle, Dun Morogh", -- 29
  "Rizz Loosebolt, Alterac Mountains", -- 30
  "Gnaz Blunderflame, Stranglethorn Vale", -- 31
  "Zan Shivsproket, Alterac Mountains", -- 32
  "Mazk Snipeshot, Stranglethorn Vale", -- 33
  "Narj Deepslice, Arathi Highlands", -- 34
  "Tunkk, Arathi Highlands", -- 35
  "Androd Fadran, Arathi Highlands", -- 36
  "Grimtak, Durotar", -- 37
  "Wunna Darkmane, Mulgore", -- 38
  "Laird, Darkshore", -- 39
  "Tari'qa, The Barrens", -- 40
  "Heldan Galesong, Darkshore", -- 41
  "Xandar Goodbeard, Loch Modan", -- 42
  "Hagrus, Orgrimmar", -- 43
  "Ulthir, Darnassus", -- 44
  "Kor'geld, Orgrimmar", -- 45
  "Valdaron, Darkshore", -- 46
  "Mahu, Thunder Bluff", -- 47
  "Borya, Orgrimmar", -- 48
  "Mavralyn, Darkshore", -- 49
  "Andrew Hilbert, Silverpine Forest", -- 50
  "Christoph Jeffcoat, Hillsbrad Foothills", -- 51
  "Helenia Olden, Dustwallow Marsh", -- 52
  "Blixrez Goodstitch, Stranglethorn Vale", -- 53
  "Hammon Karwn, Arathi Highlands", -- 54
  "Kelsey Yance, Stranglethorn Vale", -- 55
  "Hula'mahi, The Barrens", -- 56
  "Harklan Moongrove, Ashenvale", -- 57
  "Nandar Branson, Hillsbrad Foothills", -- 58
  "Jeeda, Stonetalon Mountains", -- 59
  "Drovnar Strongbrew, Arathi Highlands", -- 60
  "Glyx Brewright, Stranglethorn Vale", -- 61
  "Logannas, Feralas", -- 62
  "Bronk, Feralas", -- 63
  "Elynna, Darnassus", -- 64
  "Alexandra Bolero, Stormwind City", -- 65
  "Millie Gregorian, Tirisfal Glades", -- 66
  "Catherine Leland, Stormwind City", -- 67
  "Sewa Mistrunner, Thunder Bluff", -- 68
  "Tansy Puddlefizz, Dun Morogh", -- 69
  "Zansoa, Durotar", -- 70
  "Naal Mistrunner, Thunder Bluff", -- 71
  "Khara Deepwater, Loch Modan", -- 72
  "Shankys, Orgrimmar", -- 73
  "Deneb Walker, Arathi Highlands", -- 74
  "Balai Lok'Wein, Dustwallow Marsh", -- 75
  "Kalldan Felmoon, The Barrens", -- 76
  "Drac Roughcut, Loch Modan", -- 77
  "Brienna Starglow, Feralas", -- 78
  "Jun'ha, Arathi Highlands", -- 79
  "Vizzklick, Tanaris", -- 80
  "Clyde Ranthal, Redridge Mountains", -- 81
  "Harlown Darkweave, Ashenvale", -- 82
  "Zixil, Hillsbrad Foothills", -- 83
  "Saenorion, Darnassus", -- 84
  "Jangdor Swiftstrider, Feralas", -- 85
  "Gearcutter Cogspinner, Dun Morogh", -- 86
  "Kzixx, Duskwood", -- 87
  "Smudge Thunderwood, Alterac Mountains", -- 88
  "Harggan, The Hinterlands", -- 89
  "Gharash, Swamp of Sorrows", -- 90
  "Magnus Frostwake, Western Plaguelands", -- 91
  "Pratt McGrubben, Feralas", -- 92
  "Nioma, The Hinterlands", -- 93
  "Alchemist Pestlezugg, Tanaris", -- 94
  "Maria Lumere, Stormwind City", -- 95
  "Algernon, Tirisfal Glades", -- 96
  "Nina Lightbrew, Blasted Lands", -- 97
  "Rartar, Swamp of Sorrows", -- 98
  "Gorhak, Desolace", -- 99
  "Outfitter Eric, Dun Morogh", -- 100
  "Cowardly Crosby, Stranglethorn Vale", -- 101
  "Yuka Screwspigot, Burning Steppes", -- 102
  "Jubie Gadgetspring, Azshara", -- 103
  "Ruppo Zipcoil, The Hinterlands", -- 104
  "Super-Seller 680, Desolace", -- 105
  "Vivianna, Feralas", -- 106
  "Sheendra Tallgrass, Feralas", -- 107
  "Corporal Bluth, Stranglethorn Vale", -- 108
  "Nerrist, Stranglethorn Vale", -- 109
  "Janet Hommers, Desolace", -- 110
  "Ogg'marr, Dustwallow Marsh", -- 111
  "Kriggon Talsone, Westfall", -- 112
  "Uthok, Stranglethorn Vale", -- 113
  "Malygen, Felwood", -- 114
  "Bale, Felwood", -- 115
  "Abigail Shiel, Tirisfal Glades", -- 116
  "Soolie Berryfizz, Dun Morogh", -- 117
  "Quartermaster Miranda Breechlock, Eastern Plaguelands", -- 118
  "Plugger Spazzring, Blackrock Depths", -- 119
  "Meilosh, Felwood", -- 120
  "Dala Fairmaw, Mount Hyjal", -- 121
  "Pix Xizzix, Stranglethorn Vale", -- 122
  "Gikkix, Tanaris", -- 123
  "Qia, Winterspring", -- 124
  "Darnall, Moonglade", -- 125
  "Lorelae Wintersong, Moonglade", -- 126
  "Zannok Hidepiercer, Silithus", -- 127
  "Leonard Porter, Western Plaguelands", -- 128
  "Werg Thickblade, Tirisfal Glades", -- 129
  "Masat T'andr, Swamp of Sorrows", -- 130
  "Blimo Gadgetspring, Azshara", -- 131
  "Gigget Zipcoil, The Hinterlands", -- 132
  "Jase Farlane, Eastern Plaguelands", -- 133
  "Nergal, Un'Goro Crater", -- 134
  "Sovik, Orgrimmar", -- 135
  "Xizzer Fizzbolt, Winterspring", -- 136
  "Jabbey, Tanaris", -- 137
  "Lokhtos Darkbargainer, Blackrock Depths", -- 138
  "Wulmort Jinglepocket, Ironforge", -- 139
  "Penney Copperpinch, Orgrimmar", -- 140
  "Truk Wildbeard, The Hinterlands", -- 141
  "Dirge Quikcleave, Tanaris", -- 142
  "Shen'dralar Provisioner, Dire Maul", -- 143
  "Darian Singh, Stormwind City", -- 144
  "Crazk Sparks, Stranglethorn Vale", -- 145
  "Blizrik Buckshot, Tanaris", -- 146
  "Bombus Finespindle, Dun Morogh", -- 147
  "Tamar, Orgrimmar", -- 148
  "Joseph Moore, Tirisfal Glades", -- 149
  "Zorbin Fandazzle, Feralas", -- 150
  "Rin'wosho the Trader, Stranglethorn Vale", -- 151
  "Amy Davenport, Redridge Mountains", -- 152
  "Fyldan, Darnassus", -- 153
  "Xen'to, Orgrimmar", -- 154
  "Lieutenant General Andorov, Ruins of Ahn'Qiraj", -- 155
  "Vaean, Darnassus", -- 156
  "Kithas, Orgrimmar", -- 157
  "Kania, Silithus", -- 158
  "Mishta, Silithus", -- 159
  "Pexmit, Mount Hyjal", -- 160
  "Kalsey Sanden, Redridge Mountains", -- 161
  "Aza'bek, The Barrens", -- 162
  "Nina Surefire, Redridge Mountains", -- 163
  "Apothecary Durelle, The Barrens", -- 164
  "Stondry Darkhammer, Redridge Mountains", -- 165
  "Gor'mak, The Barrens", -- 166
  "Martha Wellsworth, Riverglades", -- 167
  "Daniel Stitchsong, Redridge Mountains", -- 168
  "Pawani, The Barrens", -- 169
  "Granny Finespindle, Ironforge", -- 170
  "Trade supplies vendors, every capital city", -- 171
  "Dani'ill, Darnassus", -- 172
  "Mivin Shadowweave, Redridge Mountains", -- 173
  "Jim'bek, The Barrens", -- 174
  "Happy Camper, Dun Morogh", -- 175
  "Fritz Fizzle, Redridge Mountains", -- 176
  "Fizzlefuse, The Barrens", -- 177
  "Aisarra Nightmeadow, Mount Hyjal", -- 178
  "Vargus, Silithus", -- 179
  "Vayn Moongaze, Zephras Isle", -- 180
  "Sutara Plainstalker, Mulgore", -- 181
  "Archmage Alvareaux, Alterac Mountains", -- 182
}

ns.RECIPE_VENDORS = {
  [2542]={1}, [2543]={1}, [2545]={1}, [2547]={1}, [2548]={1}, [2549]={1},
  [2795]={1}, [3370]={1}, [3371]={1}, [3372]={1}, [3373]={1}, [3376]={1,2},
  [3377]={1}, [3397]={3}, [3398]={nil,4}, [3449]={nil,5,6}, [3454]={nil,nil,7}, [3492]={8,9},
  [3494]={10,11}, [3496]={nil,nil,12}, [3498]={nil,13,14}, [3503]={nil,nil,15}, [3772]={16,17}, [3778]={nil,nil,18},
  [3854]={16,19}, [3857]={nil,nil,20}, [3862]={21,22}, [3869]={23}, [3870]={24,25}, [3873]={nil,nil,26},
  [3939]={27,nil,28}, [3952]={29}, [3957]={nil,nil,30}, [3969]={nil,nil,31}, [3971]={nil,nil,32}, [3979]={nil,nil,33},
  [4094]={34}, [4096]={nil,35}, [4097]={36}, [6413]={nil,37}, [6414]={nil,38}, [6415]={39},
  [6416]={nil,40}, [6418]={nil,40}, [6419]={3}, [6501]={41}, [6617]={42,43}, [6618]={44,43},
  [6624]={44,45}, [6686]={46,47}, [6688]={46,48}, [6702]={49,50}, [6703]={49,50}, [6704]={21,51},
  [6705]={52,nil,53}, [7149]={54,2}, [7213]={nil,nil,55}, [7255]={42,56}, [7256]={57,51}, [7257]={58,59},
  [7258]={60,nil,61}, [7259]={62,63}, [7630]={46,48}, [7633]={64,50}, [7639]={65,48}, [7643]={64,66},
  [7751]={67,68}, [7752]={69,70}, [7753]={69,71}, [7754]={72}, [7755]={67,71}, [7827]={67,73},
  [7828]={41,73}, [7929]={74,75}, [7953]={nil,nil,76}, [7954]={nil,nil,76}, [8607]={77,50}, [8786]={78,79},
  [8789]={nil,nil,20}, [8802]={nil,nil,80}, [9070]={81}, [9072]={16}, [9146]={82}, [9147]={nil,nil,83},
  [9202]={84,85}, [9269]={86,nil,28}, [9273]={nil,nil,87}, [9513]={nil,nil,88}, [9937]={89,90}, [10013]={nil,nil,91},
  [10509]={92,85}, [10516]={93,85}, [10840]={74,75}, [11459]={nil,nil,94}, [11473]={62,63}, [11476]={95,96},
  [11477]={97,98}, [11479]={nil,nil,94}, [11480]={nil,nil,94}, [12063]={nil,nil,99}, [12064]={64,47}, [12075]={100,48},
  [12080]={100,48}, [12081]={nil,nil,101}, [12085]={100,66}, [12089]={100,66}, [12091]={65,47}, [12093]={100,66},
  [12597]={nil,nil,102}, [12617]={nil,nil,103}, [12624]={nil,nil,104}, [15853]={nil,nil,105}, [15855]={54,2}, [15856]={106,107},
  [15861]={108,109}, [15863]={nil,19}, [15865]={110}, [15906]={52,111}, [15910]={110,19}, [15915]={112,113},
  [15933]={114,115}, [15935]={nil,116}, [16661]={nil,nil,91}, [16969]={nil,nil,91}, [16971]={nil,nil,91}, [17187]={nil,nil,94},
  [17553]={44,96}, [17554]={117,45}, [17559]={nil,nil,118}, [17560]={nil,nil,119}, [17561]={nil,nil,120}, [17562]={nil,nil,91},
  [17580]={nil,nil,91}, [17632]={nil,nil,121}, [17636]={nil,nil,122}, [17638]={nil,nil,122}, [18238]={nil,nil,123}, [18239]={nil,nil,55},
  [18240]={nil,nil,123}, [18241]={nil,nil,55}, [18242]={nil,nil,55}, [18243]={nil,nil,123}, [18244]={nil,nil,123}, [18245]={106,107},
  [18246]={106,107}, [18247]={106,107}, [18405]={nil,nil,124}, [18406]={nil,nil,125}, [18409]={nil,nil,125}, [18417]={nil,nil,124},
  [18419]={nil,nil,126}, [18423]={nil,nil,125}, [18560]={nil,nil,124}, [19048]={nil,nil,127}, [19049]={128,129}, [19050]={nil,nil,130},
  [19053]={nil,nil,131}, [19061]={92,85}, [19062]={nil,nil,132}, [19066]={nil,nil,124}, [19067]={128,129}, [19077]={nil,nil,131},
  [19080]={nil,nil,120}, [19082]={nil,nil,133}, [19084]={nil,nil,134}, [19085]={nil,nil,119}, [19088]={nil,nil,127}, [19790]={86,135},
  [19791]={86,135}, [19795]={nil,nil,136}, [19814]={nil,nil,136}, [19815]={nil,nil,136}, [20626]={nil,nil,137}, [20848]={nil,nil,138},
  [20849]={nil,nil,138}, [20853]={nil,nil,138}, [20854]={nil,nil,138}, [20855]={nil,nil,138}, [20872]={nil,nil,138}, [20873]={nil,nil,138},
  [20874]={nil,nil,138}, [20876]={nil,nil,138}, [20890]={nil,nil,138}, [20897]={nil,nil,138}, [20916]={41,73}, [21143]={139,140},
  [21144]={139,140}, [22480]={141,nil,142}, [22711]={nil,nil,18}, [22902]={nil,nil,143}, [23066]={nil,135}, [23067]={144},
  [23068]={nil,nil,145}, [23069]={nil,nil,146}, [23071]={nil,nil,33}, [23077]={nil,nil,136}, [23080]={nil,nil,136}, [23190]={147,148},
  [23399]={84,149}, [23507]={nil,nil,150}, [23628]={nil,nil,120}, [23629]={nil,nil,120}, [23632]={nil,nil,118}, [23633]={nil,nil,118},
  [23636]={nil,nil,138}, [23637]={nil,nil,138}, [23638]={nil,nil,138}, [23639]={nil,nil,138}, [23650]={nil,nil,138}, [23652]={nil,nil,138},
  [23653]={nil,nil,138}, [23662]={nil,nil,120}, [23663]={nil,nil,120}, [23664]={nil,nil,118}, [23665]={nil,nil,118}, [23666]={nil,nil,138},
  [23667]={nil,nil,138}, [23703]={nil,nil,120}, [23704]={nil,nil,120}, [23705]={nil,nil,118}, [23706]={nil,nil,118}, [23707]={nil,nil,138},
  [23708]={nil,nil,138}, [23709]={nil,nil,138}, [23710]={nil,nil,138}, [23787]={nil,nil,118}, [24091]={nil,nil,151}, [24092]={nil,nil,151},
  [24093]={nil,nil,151}, [24121]={nil,nil,151}, [24122]={nil,nil,151}, [24123]={nil,nil,151}, [24124]={nil,nil,151}, [24125]={nil,nil,151},
  [24136]={nil,nil,151}, [24137]={nil,nil,151}, [24138]={nil,nil,151}, [24139]={nil,nil,151}, [24140]={nil,nil,151}, [24141]={nil,nil,151},
  [24356]={nil,nil,151}, [24357]={nil,nil,151}, [24365]={nil,nil,151}, [24366]={nil,nil,151}, [24367]={nil,nil,151}, [24368]={nil,nil,151},
  [24399]={nil,nil,138}, [24418]={nil,111}, [24940]={152}, [25146]={nil,nil,138}, [25704]={153,154}, [25954]={153,154},
  [26085]={nil,nil,80}, [27586]={nil,nil,155}, [27590]={nil,nil,155}, [27658]={156,157}, [27659]={nil,nil,158}, [27724]={nil,nil,159},
  [27725]={nil,nil,159}, [28210]={nil,nil,159}, [28480]={nil,nil,159}, [28481]={nil,nil,159}, [28482]={nil,nil,159}, [1244436]={nil,nil,160},
  [1249963]={161,162}, [1249964]={161,162}, [1249965]={161,162}, [1249966]={161,162}, [1249967]={161,162}, [1249968]={161,162},
  [1250777]={163,164}, [1250778]={163,164}, [1250780]={163,164}, [1250782]={163,164}, [1250784]={163,164}, [1250785]={163,164},
  [1250786]={163,164}, [1250787]={163,164}, [1250789]={163,164}, [1250790]={163,164}, [1250791]={163,164}, [1250792]={163,164},
  [1250794]={163,164}, [1250796]={163,164}, [1250797]={163,164}, [1250799]={163,164}, [1250800]={163,164}, [1250801]={163,164},
  [1251731]={163,164}, [1251732]={nil,nil,99}, [1251734]={163,164}, [1251737]={163,164}, [1251738]={nil,nil,99}, [1251740]={163,164},
  [1251743]={163,164}, [1251747]={163,164}, [1251748]={163,164}, [1251749]={163,164}, [1251751]={163,164}, [1251752]={163,164},
  [1252252]={165,166}, [1252253]={165,166}, [1252254]={165,166}, [1252255]={165,166}, [1252256]={165,166}, [1252257]={165,166},
  [1252258]={165,166}, [1252259]={165,166}, [1252260]={165,166}, [1252261]={165,166}, [1252262]={165,166}, [1252263]={165,166},
  [1252264]={165,166}, [1252265]={165,166}, [1252266]={165,166}, [1252267]={165,166}, [1252268]={165,166}, [1252269]={165,166},
  [1252270]={165,166}, [1252271]={165,166}, [1252272]={165,166}, [1252273]={165,166}, [1252274]={165,166}, [1252275]={165,166},
  [1252276]={165,166}, [1252277]={165,166}, [1252278]={165,166}, [1252279]={165,166}, [1252280]={165,166}, [1252281]={165,166},
  [1252287]={nil,nil,99}, [1252310]={165,166}, [1252311]={165,166}, [1252312]={165,166}, [1252313]={165,166}, [1252314]={165,166},
  [1252315]={165,166}, [1252316]={165,166}, [1252317]={165,166}, [1252318]={165,166}, [1252319]={165,166}, [1252320]={165,166},
  [1252321]={165,166}, [1252322]={165,166}, [1252324]={165,166}, [1252325]={165,166}, [1252326]={165,166}, [1252327]={165,166},
  [1252328]={165,166}, [1252329]={165,166}, [1252330]={165,166}, [1252331]={165,166}, [1252332]={165,166}, [1252333]={165,166},
  [1252334]={165,166}, [1252344]={165,166}, [1252345]={165,166}, [1252346]={165,166}, [1252355]={nil,nil,99}, [1252357]={nil,nil,167},
  [1252362]={165,166}, [1252363]={165,166}, [1252365]={nil,nil,160}, [1252368]={165,166}, [1254966]={168,169}, [1254974]={nil,nil,160},
  [1254982]={168,169}, [1254983]={168,169}, [1254984]={168,169}, [1254985]={168,169}, [1254994]={168,169}, [1254995]={168,169},
  [1254996]={168,169}, [1254997]={168,169}, [1255000]={168,169}, [1255001]={168,169}, [1255002]={168,169}, [1255003]={168,169},
  [1255004]={168,169}, [1255005]={168,169}, [1255006]={168,169}, [1255007]={168,169}, [1255030]={nil,nil,160}, [1255031]={168,169},
  [1255032]={168,169}, [1255033]={168,169}, [1255034]={168,169}, [1255035]={168,169}, [1255043]={168,169}, [1255044]={168,169},
  [1255045]={168,169}, [1255046]={168,169}, [1255047]={168,169}, [1255050]={168,169}, [1255051]={168,169}, [1255052]={168,169},
  [1255053]={168,169}, [1255054]={168,169}, [1255055]={168,169}, [1255056]={168,169}, [1255057]={168,169}, [1255058]={168,169},
  [1255059]={168,169}, [1255065]={168,169}, [1255066]={168,169}, [1255067]={168,169}, [1255068]={168,169}, [1255069]={168,169},
  [1255070]={168,169}, [1255071]={168,169}, [1255073]={168,169}, [1255074]={nil,nil,99}, [1255075]={170}, [1255076]={170},
  [1255077]={170}, [1255078]={170}, [1255079]={170}, [1255080]={170}, [1255081]={170}, [1255082]={168,169},
  [1255083]={168,169}, [1255084]={168,169}, [1255085]={168,169}, [1255086]={168,169}, [1255087]={168,169}, [1255095]={84,47},
  [1255096]={84,47}, [1255097]={168,169}, [1255098]={168,169}, [1255099]={168,169}, [1255100]={168,169}, [1255101]={168,169},
  [1255102]={168,169}, [1255104]={168,169}, [1255105]={168,169}, [1255106]={168,169}, [1255107]={168,169}, [1255108]={168,169},
  [1255109]={168,169}, [1255116]={168,169}, [1255117]={168,169}, [1255118]={168,169}, [1255119]={168,169}, [1255120]={168,169},
  [1255121]={168,169}, [1255123]={nil,nil,171}, [1255124]={nil,nil,171}, [1255125]={168,169}, [1255126]={168,169}, [1255127]={168,169},
  [1255128]={168,169}, [1255129]={168,169}, [1255130]={168,169}, [1255137]={168,169}, [1255138]={168,169}, [1255139]={168,169},
  [1255140]={168,169}, [1255141]={168,169}, [1255142]={168,169}, [1255143]={170}, [1255144]={170}, [1255145]={170},
  [1255146]={170}, [1257013]={172,48}, [1257017]={172,48}, [1257370]={173,174}, [1257371]={173,174}, [1257372]={173,174},
  [1257373]={173,174}, [1257374]={173,174}, [1257375]={173,174}, [1257382]={173,174}, [1257383]={173,174}, [1257384]={173,174},
  [1257385]={173,174}, [1257386]={173,174}, [1257387]={173,174}, [1257388]={173,174}, [1257389]={173,174}, [1257390]={173,174},
  [1257391]={173,174}, [1257392]={173,174}, [1257393]={173,174}, [1257400]={173,174}, [1257401]={173,174}, [1257402]={173,174},
  [1257403]={173,174}, [1257404]={173,174}, [1257405]={173,174}, [1257406]={173,174}, [1257407]={173,174}, [1257408]={173,174},
  [1257409]={173,174}, [1257410]={173,174}, [1257411]={173,174}, [1257412]={nil,nil,99}, [1257419]={173,174}, [1257420]={173,174},
  [1257421]={173,174}, [1257422]={173,174}, [1257423]={173,174}, [1257424]={173,174}, [1257437]={173,174}, [1257438]={173,174},
  [1257439]={173,174}, [1257440]={173,174}, [1257441]={173,174}, [1257443]={173,174}, [1257450]={173,174}, [1257451]={173,174},
  [1257452]={173,174}, [1257453]={173,174}, [1257454]={173,174}, [1257455]={173,174}, [1257456]={173,174}, [1257457]={173,174},
  [1257458]={173,174}, [1257459]={173,174}, [1257460]={173,174}, [1257461]={173,174}, [1257465]={173,174}, [1257466]={173,174},
  [1257467]={173,174}, [1257468]={173,174}, [1257469]={173,174}, [1257470]={173,174}, [1257471]={173,174}, [1257479]={173,174},
  [1257480]={173,174}, [1257481]={173,174}, [1257482]={173,174}, [1257483]={173,174}, [1257484]={173,174}, [1257487]={nil,nil,160},
  [1257492]={nil,nil,121}, [1262978]={nil,nil,175}, [1262996]={nil,nil,175}, [1263005]={nil,nil,175}, [1263031]={nil,nil,175}, [1263032]={nil,nil,175},
  [1263034]={nil,nil,175}, [1263041]={nil,nil,175}, [1266893]={176,177}, [1266905]={176,177}, [1266906]={176,177}, [1266907]={176,177},
  [1266908]={176,177}, [1266909]={176,177}, [1266912]={176,177}, [1266914]={176,177}, [1266919]={176,177}, [1266920]={176,177},
  [1266923]={176,177}, [1266924]={176,177}, [1266925]={176,177}, [1266935]={176,177}, [1266936]={nil,nil,160}, [1266937]={176,177},
  [1266938]={176,177}, [1266940]={176,177}, [1283400]={nil,nil,175}, [1286792]={nil,nil,99}, [1286796]={nil,nil,99}, [1292920]={nil,nil,178},
  [1292921]={nil,nil,178}, [1292923]={nil,nil,178}, [1292924]={nil,nil,178}, [1292925]={nil,nil,178}, [1292926]={nil,nil,178}, [1292927]={nil,nil,178},
  [1292928]={nil,nil,178}, [1292929]={nil,nil,178}, [1292930]={nil,nil,178}, [1292931]={nil,nil,178}, [1292932]={nil,nil,178}, [1292933]={nil,nil,178},
  [1292934]={nil,nil,178}, [1292935]={nil,nil,178}, [1292936]={nil,nil,178}, [1292937]={nil,nil,178}, [1292938]={nil,nil,178}, [1292939]={nil,nil,178},
  [1292940]={nil,nil,178}, [1292941]={nil,nil,178}, [1292942]={nil,nil,178}, [1292943]={nil,nil,178}, [1292944]={nil,nil,178}, [1292945]={nil,nil,178},
  [1292946]={nil,nil,178}, [1292947]={nil,nil,178}, [1292948]={nil,nil,178}, [1292949]={nil,nil,178}, [1292950]={nil,nil,178}, [1292951]={nil,nil,178},
  [1292952]={nil,nil,178}, [1292953]={nil,nil,178}, [1292954]={nil,nil,178}, [1292955]={nil,nil,178}, [1292956]={nil,nil,178}, [1292957]={nil,nil,178},
  [1292958]={nil,nil,178}, [1292959]={nil,nil,178}, [1292960]={nil,nil,178}, [1292961]={nil,nil,178}, [1292962]={nil,nil,178}, [1292963]={nil,nil,178},
  [1292964]={nil,nil,178}, [1292965]={nil,nil,178}, [1292966]={nil,nil,178}, [1292967]={nil,nil,178}, [1292968]={nil,nil,178}, [1292969]={nil,nil,178},
  [1292970]={nil,nil,178}, [1292971]={nil,nil,178}, [1292972]={nil,nil,178}, [1292973]={nil,nil,178}, [1292974]={nil,nil,178}, [1292975]={nil,nil,178},
  [1292976]={nil,nil,178}, [1292977]={nil,nil,178}, [1292978]={nil,nil,178}, [1292979]={nil,nil,178}, [1292980]={nil,nil,178}, [1292981]={nil,nil,178},
  [1292982]={nil,nil,178}, [1292983]={nil,nil,178}, [1292984]={nil,nil,178}, [1292985]={nil,nil,178}, [1292986]={nil,nil,178}, [1292987]={nil,nil,178},
  [1292988]={nil,nil,178}, [1294014]={nil,nil,121}, [1295834]={nil,nil,167}, [1297120]={nil,nil,159}, [1297121]={nil,nil,159}, [1297122]={nil,nil,159},
  [1297123]={nil,nil,159}, [1297124]={nil,nil,159}, [1297125]={nil,nil,159}, [1297138]={nil,nil,179}, [1297139]={nil,nil,179}, [1297140]={nil,nil,179},
  [1297141]={nil,nil,179}, [1297142]={nil,nil,179}, [1297143]={nil,nil,179}, [1299914]={nil,nil,178}, [1299915]={nil,nil,178}, [1299916]={nil,nil,178},
  [1299917]={nil,nil,178}, [1301421]={nil,nil,180}, [1301422]={nil,nil,180}, [1301423]={nil,nil,180}, [1301424]={nil,nil,180}, [1301425]={nil,nil,180},
  [1301426]={nil,nil,180}, [1301427]={nil,nil,180}, [1301428]={nil,nil,180}, [1301429]={nil,nil,180}, [1301430]={nil,nil,180}, [1301431]={nil,nil,180},
  [1301432]={nil,nil,180}, [1301433]={nil,nil,180}, [1301434]={nil,nil,180}, [1301435]={nil,nil,180}, [1301436]={nil,nil,180}, [1301437]={nil,nil,180},
  [1301438]={nil,nil,180}, [1301439]={nil,nil,180}, [1301440]={nil,nil,180}, [1301441]={nil,nil,180}, [1301442]={nil,nil,180}, [1301443]={nil,nil,180},
  [1301444]={nil,nil,180}, [1301445]={nil,nil,180}, [1301446]={nil,nil,180}, [1301447]={nil,nil,180}, [1301448]={nil,nil,180}, [1301449]={nil,nil,180},
  [1301450]={nil,nil,180}, [1301451]={nil,nil,180}, [1301452]={nil,nil,180}, [1301453]={nil,nil,180}, [1301454]={nil,nil,180}, [1301455]={nil,nil,180},
  [1301456]={nil,nil,180}, [1301457]={nil,nil,180}, [1301458]={nil,nil,180}, [1301459]={nil,nil,180}, [1301460]={nil,nil,180}, [1301461]={nil,nil,180},
  [1301462]={nil,nil,180}, [1301463]={nil,nil,180}, [1301464]={nil,nil,180}, [1301465]={nil,nil,180}, [1301466]={nil,nil,180}, [1301468]={nil,nil,180},
  [1301469]={nil,nil,180}, [1301526]={nil,181}, [1301527]={nil,181}, [1301528]={nil,181}, [1301529]={nil,181}, [1301530]={nil,181},
  [1301531]={nil,181}, [1301532]={nil,181}, [1301533]={nil,181}, [1301534]={182}, [1301535]={182}, [1301536]={182},
  [1301537]={182}, [1301538]={182}, [1301539]={182}, [1301540]={182}, [1301541]={182}, [1302604]={84},
  [1308178]={176,177}, [1308179]={176,177}, [1308180]={176,177}, [1308183]={176,177}, [1308184]={176,177}, [1308185]={176,177},
  [1308186]={176,177}, [1317958]={176,177}, [1317959]={176,177}, [1317960]={176,177}, [1317961]={176,177},
}
