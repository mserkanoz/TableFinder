import 'turkey_locations.dart';

// Ireland: the 26 traditional counties (alphabetical; the codes are stored in
// Firestore — never reorder them), each with its main towns. Dublin also lists
// the city and its larger suburbs. New towns may be added anywhere in a list.

const List<Province> irishCounties = [
  Province(1, 'Carlow', ['Bagenalstown', 'Borris', 'Carlow', 'Tullow']),
  Province(2, 'Cavan', ['Bailieborough', 'Ballyjamesduff', 'Belturbet', 'Cavan', 'Cootehill', 'Kingscourt', 'Virginia']),
  Province(3, 'Clare', [
    'Ennis', 'Ennistymon', 'Kilkee', 'Killaloe', 'Kilrush', 'Lahinch', 'Newmarket-on-Fergus', 'Shannon',
    'Sixmilebridge',
  ]),
  Province(4, 'Cork', [
    'Ballincollig', 'Bandon', 'Bantry', 'Blarney', 'Carrigaline', 'Charleville', 'Clonakilty', 'Cobh', 'Cork',
    'Fermoy', 'Glanmire', 'Kinsale', 'Macroom', 'Mallow', 'Midleton', 'Mitchelstown', 'Passage West', 'Skibbereen',
    'Youghal',
  ]),
  Province(5, 'Donegal', [
    'Ballybofey', 'Ballyshannon', 'Buncrana', 'Bundoran', 'Carndonagh', 'Donegal', 'Dungloe', 'Killybegs',
    'Letterkenny', 'Lifford', 'Moville',
  ]),
  Province(6, 'Dublin', [
    'Balbriggan', 'Blackrock', 'Blanchardstown', 'Clondalkin', 'Donabate', 'Dublin City', 'Dún Laoghaire', 'Dundrum',
    'Howth', 'Lucan', 'Malahide', 'Rush', 'Skerries', 'Swords', 'Tallaght',
  ]),
  Province(7, 'Galway', ['Athenry', 'Ballinasloe', 'Clifden', 'Galway', 'Gort', 'Loughrea', 'Oranmore', 'Portumna', 'Tuam']),
  Province(8, 'Kerry', ['Cahersiveen', 'Castleisland', 'Dingle', 'Kenmare', 'Killarney', 'Killorglin', 'Listowel', 'Tralee']),
  Province(9, 'Kildare', [
    'Athy', 'Celbridge', 'Clane', 'Kilcock', 'Kildare', 'Leixlip', 'Maynooth', 'Monasterevin', 'Naas', 'Newbridge',
  ]),
  Province(10, 'Kilkenny', ['Callan', 'Castlecomer', 'Graiguenamanagh', 'Kilkenny', 'Thomastown']),
  Province(11, 'Laois', ['Abbeyleix', 'Mountmellick', 'Mountrath', 'Portarlington', 'Portlaoise', 'Stradbally']),
  Province(12, 'Leitrim', ['Ballinamore', 'Carrick-on-Shannon', 'Drumshanbo', 'Manorhamilton', 'Mohill']),
  Province(13, 'Limerick', ['Abbeyfeale', 'Adare', 'Castleconnell', 'Kilmallock', 'Limerick', 'Newcastle West', 'Rathkeale']),
  Province(14, 'Longford', ['Ballymahon', 'Edgeworthstown', 'Granard', 'Longford']),
  Province(15, 'Louth', ['Ardee', 'Carlingford', 'Drogheda', 'Dundalk', 'Dunleer']),
  Province(16, 'Mayo', ['Ballina', 'Ballinrobe', 'Belmullet', 'Castlebar', 'Claremorris', 'Knock', 'Swinford', 'Westport']),
  Province(17, 'Meath', ['Ashbourne', 'Dunboyne', 'Dunshaughlin', 'Enfield', 'Kells', 'Laytown', 'Navan', 'Ratoath', 'Trim']),
  Province(18, 'Monaghan', ['Ballybay', 'Carrickmacross', 'Castleblayney', 'Clones', 'Monaghan']),
  Province(19, 'Offaly', ['Banagher', 'Birr', 'Clara', 'Edenderry', 'Tullamore']),
  Province(20, 'Roscommon', ['Ballaghaderreen', 'Boyle', 'Castlerea', 'Roscommon', 'Strokestown']),
  Province(21, 'Sligo', ['Ballymote', 'Enniscrone', 'Sligo', 'Strandhill', 'Tubbercurry']),
  Province(22, 'Tipperary', [
    'Cahir', 'Carrick-on-Suir', 'Cashel', 'Clonmel', 'Nenagh', 'Roscrea', 'Templemore', 'Thurles', 'Tipperary',
  ]),
  Province(23, 'Waterford', ['Dungarvan', 'Dunmore East', 'Lismore', 'Portlaw', 'Tramore', 'Waterford']),
  Province(24, 'Westmeath', ['Athlone', 'Castlepollard', 'Kinnegad', 'Moate', 'Mullingar']),
  Province(25, 'Wexford', ['Bunclody', 'Enniscorthy', 'Gorey', 'New Ross', 'Rosslare', 'Wexford']),
  Province(26, 'Wicklow', ['Arklow', 'Baltinglass', 'Blessington', 'Bray', 'Greystones', 'Rathdrum', 'Wicklow']),
];
