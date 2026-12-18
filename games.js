/*
  Pancake Games list. The home page and the play page both read this file.
  "Update Games.bat" rebuilds it from the Game and Icons folders, so you do not need to edit it by hand.

  What the update keeps from this file: the ORDER of the games, and any changes you make to
  title, icon, ratio, tags, credit and iconBg. It adds new games at the end and removes games whose file is gone.

  slug     short id (g1, g2, g3 ...), the same number as the game's file. Used only inside the site.
           It never changes when you rename a game's file.
  title    the name, written as separate letters, with " " between words, for example ["S","l","o","p","e"].
           To change a name, change these letters.
  icon     picture shown on the home page (square works best). Empty = first letter of the title.
  path     the game's HTML file.
  ratio    shape of the game screen. "16 / 9" suits most games; use "4 / 3" for older ones.
  tags     optional extra words the search box will match.
  credit   optional small line under the game's name.
  iconBg   optional colour behind a see-through icon, for example "#FFFFFF" for white.
  hash     filled in by "Update Games.bat". It lets the update recognise a game after you rename its file,
           so the display name stays. Leave it alone.
*/
window.PANCAKE = {
  "games": [
    {
      "slug": "g1",
      "title": ["E","a","g","l","e","r","c","r","a","f","t"," ","1",".","8"],
      "icon": "Icons/1.png",
      "path": "Game/1.html",
      "ratio": "16 / 9",
      "hash": "381A09486544BE39B64B36C7A8F7D761558153CD"
    },
    {
      "slug": "g2",
      "title": ["E","a","g","l","e","r","c","r","a","f","t"," ","1",".","1","2",".","2"],
      "icon": "Icons/2.png",
      "path": "Game/2.html",
      "ratio": "16 / 9",
      "hash": "6C0B717F5B5A00487EAA22E40A25E27EFAED4BBD"
    },
    {
      "slug": "g30",
      "title": ["E","a","g","l","e","r","c","r","a","f","t"," ","2","6",".","3"],
      "icon": "Icons/30.png",
      "path": "Game/30.html",
      "ratio": "16 / 9",
      "hash": "5363EA4BFF0FFE6A603E4AF67025B01C5A023A7F"
    },
    {
      "slug": "g3",
      "title": ["R","e","t","r","o"," ","B","o","w","l"],
      "icon": "Icons/3.png",
      "path": "Game/3.html",
      "ratio": "16 / 9",
      "hash": "53944CE6586BFF5416FAC1DC60EE2A22E747DF5D"
    },
    {
      "slug": "g4",
      "title": ["R","e","t","r","o"," ","B","o","w","l"," ","C","o","l","l","e","g","e"],
      "icon": "Icons/4.png",
      "path": "Game/4.html",
      "ratio": "16 / 9",
      "hash": "685CEAC41E0093A5E8DA2753CF940794218A7C38"
    },
    {
      "slug": "g5",
      "title": ["S","l","o","p","e"],
      "icon": "Icons/5.png",
      "path": "Game/5.html",
      "ratio": "16 / 9",
      "hash": "BC46288B2B957BDD14C0878115406184F6BF7CD2"
    },
    {
      "slug": "g6",
      "title": ["M","o","n","k","e","y"," ","M","a","r","t"],
      "icon": "Icons/6.png",
      "path": "Game/6.html",
      "ratio": "16 / 9",
      "hash": "22253A3003F540F16A18168A97C2E1819379FD84"
    },
    {
      "slug": "g7",
      "title": ["C","o","o","k","i","e"," ","C","l","i","c","k","e","r"],
      "icon": "Icons/7.png",
      "path": "Game/7.html",
      "ratio": "16 / 9",
      "hash": "1A85A6651C59EA42FF09E27F1320AA660C40A8FF"
    },
    {
      "slug": "g8",
      "title": ["S","n","o","w"," ","R","i","d","e","r"," ","3","d"],
      "icon": "Icons/8.png",
      "path": "Game/8.html",
      "ratio": "16 / 9",
      "hash": "B9A59AEA2BE691D03503D8CF755A5F565713E8C9"
    },
    {
      "slug": "g9",
      "title": ["R","a","c","e"," ","S","u","r","v","i","v","a","l"," ","A","r","e","n","a"," ","K","i","n","g"],
      "icon": "Icons/9.png",
      "path": "Game/9.html",
      "ratio": "16 / 9",
      "hash": "D678CA3205B9FD268E547F15C58B19EBD090B5E0"
    },
    {
      "slug": "g10",
      "title": ["E","s","c","a","p","e"," ","R","o","a","d"],
      "icon": "Icons/10.png",
      "path": "Game/10.html",
      "ratio": "16 / 9",
      "hash": "97DE44FC84B67329D163FE9FE3A7C0113D2FD866"
    },
    {
      "slug": "g11",
      "title": ["E","s","c","a","p","e"," ","R","o","a","d"," ","2"],
      "icon": "Icons/11.png",
      "path": "Game/11.html",
      "ratio": "16 / 9",
      "hash": "C7601087101C776947BDD35B4C2F647C74C186B0"
    },
    {
      "slug": "g12",
      "title": ["E","s","c","a","p","e"," ","R","o","a","d"," ","3"],
      "icon": "Icons/12.png",
      "path": "Game/12.html",
      "ratio": "16 / 9",
      "hash": "C1B95C7554E01429B7ED25AC815E53FA746ECDB6"
    },
    {
      "slug": "g13",
      "title": ["D","r","i","v","e"," ","M","a","d"],
      "icon": "Icons/13.png",
      "path": "Game/13.html",
      "ratio": "16 / 9",
      "hash": "5B337520FF07AFD2BEB37BAE42D53940F58D1B00"
    },
    {
      "slug": "g14",
      "title": ["C","l","u","s","t","e","r"," ","R","u","s","h"],
      "icon": "Icons/14.png",
      "path": "Game/14.html",
      "ratio": "16 / 9",
      "hash": "CB4C28AF42E4BFA58C8AE5DFF29CEF63E5AA7F2E"
    },
    {
      "slug": "g15",
      "title": ["G","e","o","m","e","t","r","y"," ","D","a","s","h"," ","L","i","t","e"],
      "icon": "Icons/15.png",
      "path": "Game/15.html",
      "ratio": "16 / 9",
      "hash": "11ABBB6938C26FA9936720AF09ACB6BB061B4119"
    },
    {
      "slug": "g16",
      "title": ["R","o","o","f","t","o","p"," ","S","n","i","p","e","r","s"," ","2"],
      "icon": "Icons/16.png",
      "path": "Game/16.html",
      "ratio": "16 / 9",
      "hash": "281E6D7DD04DFEEE39924736589B44907F9FB757"
    },
    {
      "slug": "g17",
      "title": ["B","a","s","k","e","t"," ","R","a","n","d","o","m"],
      "icon": "Icons/17.png",
      "path": "Game/17.html",
      "ratio": "16 / 9",
      "hash": "A5D5945B06E2EFDB64874C4B3C99FC19BD0C1DFD"
    },
    {
      "slug": "g18",
      "title": ["B","a","s","e","b","a","l","l"," ","B","r","o","s"],
      "icon": "Icons/18.png",
      "path": "Game/18.html",
      "ratio": "16 / 9",
      "hash": "C462566439460E9C761CDFB34E433431C4416EAD"
    },
    {
      "slug": "g19",
      "title": ["B","a","s","k","e","t"," ","B","r","o","s"],
      "icon": "Icons/19.png",
      "path": "Game/19.html",
      "ratio": "16 / 9",
      "hash": "0CAE7EEC91AC1A0366F6B1DDF1CB74D7065E0C00"
    },
    {
      "slug": "g20",
      "title": ["F","o","o","t","b","a","l","l"," ","B","r","o","s"],
      "icon": "Icons/20.png",
      "path": "Game/20.html",
      "ratio": "16 / 9",
      "hash": "C0ED7F1BDA0669BF7EB18A49DC626D2F971D5F91"
    },
    {
      "slug": "g21",
      "title": ["R","a","g","d","o","l","l"," ","A","r","c","h","e","r","s"],
      "icon": "Icons/21.png",
      "path": "Game/21.html",
      "ratio": "16 / 9",
      "hash": "BAEE9A360C5436AB260C85BE727E4D92DF2DF27D"
    },
    {
      "slug": "g22",
      "title": ["R","a","g","d","o","l","l"," ","H","i","t"],
      "icon": "Icons/22.png",
      "path": "Game/22.html",
      "ratio": "16 / 9",
      "hash": "59982ED0B9FB3FC42525BD2B10A3F466830E292B"
    },
    {
      "slug": "g23",
      "title": ["T","e","r","r","i","t","o","r","i","a","l",".","i","o"],
      "icon": "Icons/23.png",
      "path": "Game/23.html",
      "ratio": "16 / 9",
      "hash": "3DD0318BC4DBDF3D9589631F87D496C335296622"
    },
    {
      "slug": "g24",
      "title": ["C","l","a","s","h"," ","O","f"," ","V","i","k","i","n","g","s"],
      "icon": "Icons/24.png",
      "path": "Game/24.html",
      "ratio": "16 / 9",
      "hash": "81F02980AEE08952594A26F50AD699D505AC2D36"
    },
    {
      "slug": "g25",
      "title": ["B","i","t"," ","P","l","a","n","e","s"],
      "icon": "Icons/25.png",
      "path": "Game/25.html",
      "ratio": "16 / 9",
      "hash": "F159B411FE8D3FDC9AB6EC4655B6077C4E8E22AC"
    },
    {
      "slug": "g26",
      "title": ["D","r","i","f","t"," ","B","o","s","s"],
      "icon": "Icons/26.png",
      "path": "Game/26.html",
      "ratio": "16 / 9",
      "hash": "47C6C2E67818C28F7ADF276EA886A858E1D58839"
    },
    {
      "slug": "g27",
      "title": ["P","e","o","p","l","e"," ","P","l","a","y","g","r","o","u","n","d"],
      "icon": "Icons/27.png",
      "path": "Game/27.html",
      "ratio": "16 / 9",
      "hash": "9D4C6A265D925ECB9C509F60DCC5D3637B90AFA2"
    },
    {
      "slug": "g31",
      "title": ["W","a","c","k","y"," ","F","l","i","p"],
      "icon": "Icons/31.png",
      "path": "Game/31.html",
      "ratio": "16 / 9",
      "hash": "27E993BEF3BB85EBD3A75F22311C7FC5BB535AE6"
    },
    {
      "slug": "g28",
      "title": ["R","o","w","d","y"," ","C","i","t","y"," ","W","r","e","s","t","l","i","n","g"],
      "icon": "Icons/28.png",
      "path": "Game/28.html",
      "ratio": "16 / 9",
      "hash": "A1D8E679E307294FD0DBC62DB278D4B6CA0CFEA0"
    },
    {
      "slug": "g32",
      "title": ["T","a","g"],
      "icon": "Icons/32.png",
      "path": "Game/32.html",
      "ratio": "16 / 9",
      "hash": "A8C77A7A068BB5B14B3E2E61C15BE00A33D023AB"
    },
    {
      "slug": "g33",
      "title": ["R","i","s","e"," ","U","p"],
      "icon": "Icons/33.png",
      "path": "Game/33.html",
      "ratio": "16 / 9",
      "hash": "D8B77DE43AB0E517C77F898FB37A57B62B69ED13"
    },
    {
      "slug": "g29",
      "title": ["W","u","r","s","t"," ","C","l","i","e","n","t"],
      "icon": "Icons/29.png",
      "path": "Game/29.html",
      "ratio": "16 / 9",
      "tags": ["minecraft", "eaglercraft"],
      "iconBg": "#FFFFFF",
      "hash": "F341F61CFC65D5A922ABDA5544A5749F002FEFA0"
    }
  ]
};
