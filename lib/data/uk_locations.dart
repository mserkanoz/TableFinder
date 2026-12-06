import 'turkey_locations.dart';

// United Kingdom: the 12 ITL 1 regions (England's 9 regions plus Wales,
// Scotland and Northern Ireland), each with its main cities and towns.
// London is listed by its 32 boroughs plus the City of London, which are more
// useful for meeting in person. The codes are stored in Firestore — never
// reorder them; new towns may be added anywhere in a list.

const List<Province> ukRegions = [
  Province(1, 'North East England', [
    'Alnwick', 'Ashington', 'Berwick-upon-Tweed', 'Bishop Auckland', 'Blyth', 'Chester-le-Street', 'Consett',
    'Cramlington', 'Darlington', 'Durham', 'Gateshead', 'Guisborough', 'Hartlepool', 'Hexham', 'Jarrow',
    'Middlesbrough', 'Morpeth', 'Newcastle upon Tyne', 'Newton Aycliffe', 'North Shields', 'Peterlee', 'Redcar',
    'Seaham', 'South Shields', 'Stockton-on-Tees', 'Sunderland', 'Wallsend', 'Washington', 'Whitley Bay',
  ]),
  Province(2, 'North West England', [
    'Accrington', 'Altrincham', 'Ashton-under-Lyne', 'Barrow-in-Furness', 'Birkenhead', 'Blackburn', 'Blackpool',
    'Bolton', 'Bootle', 'Burnley', 'Bury', 'Carlisle', 'Chester', 'Chorley', 'Crewe', 'Ellesmere Port', 'Fleetwood',
    'Kendal', 'Kirkby', 'Lancaster', 'Leigh', 'Liverpool', 'Lytham St Annes', 'Macclesfield', 'Manchester',
    'Morecambe', 'Northwich', 'Oldham', 'Penrith', 'Preston', 'Rochdale', 'Runcorn', 'Sale', 'Salford',
    'Skelmersdale', 'Southport', 'St Helens', 'Stockport', 'Wallasey', 'Warrington', 'Whitehaven', 'Widnes',
    'Wigan', 'Wilmslow', 'Workington',
  ]),
  Province(3, 'Yorkshire and the Humber', [
    'Barnsley', 'Batley', 'Beverley', 'Bradford', 'Bridlington', 'Castleford', 'Cleethorpes', 'Dewsbury',
    'Doncaster', 'Goole', 'Grimsby', 'Halifax', 'Harrogate', 'Huddersfield', 'Hull', 'Ilkley', 'Keighley', 'Leeds',
    'Northallerton', 'Pontefract', 'Ripon', 'Rotherham', 'Scarborough', 'Scunthorpe', 'Selby', 'Sheffield',
    'Skipton', 'Wakefield', 'Whitby', 'York',
  ]),
  Province(4, 'East Midlands', [
    'Beeston', 'Belper', 'Boston', 'Buxton', 'Chesterfield', 'Coalville', 'Corby', 'Daventry', 'Derby',
    'Gainsborough', 'Glossop', 'Grantham', 'Hinckley', 'Hucknall', 'Ilkeston', 'Kettering', 'Leicester', 'Lincoln',
    'Long Eaton', 'Loughborough', 'Mansfield', 'Market Harborough', 'Matlock', 'Melton Mowbray', 'Newark-on-Trent',
    'Northampton', 'Nottingham', 'Oakham', 'Rushden', 'Skegness', 'Sleaford', 'Spalding', 'Stamford',
    'Swadlincote', 'Wellingborough', 'Worksop',
  ]),
  Province(5, 'West Midlands', [
    'Birmingham', 'Bromsgrove', 'Burton upon Trent', 'Cannock', 'Coventry', 'Dudley', 'Evesham', 'Halesowen',
    'Hereford', 'Kenilworth', 'Kidderminster', 'Leamington Spa', 'Leek', 'Lichfield', 'Malvern',
    'Newcastle-under-Lyme', 'Nuneaton', 'Oswestry', 'Redditch', 'Rugby', 'Shrewsbury', 'Solihull', 'Stafford',
    'Stoke-on-Trent', 'Stourbridge', 'Stratford-upon-Avon', 'Sutton Coldfield', 'Tamworth', 'Telford', 'Walsall',
    'Warwick', 'West Bromwich', 'Wolverhampton', 'Worcester',
  ]),
  Province(6, 'East of England', [
    'Basildon', 'Bedford', "Bishop's Stortford", 'Borehamwood', 'Braintree', 'Brentwood', 'Bury St Edmunds',
    'Cambridge', 'Chelmsford', 'Clacton-on-Sea', 'Colchester', 'Ely', 'Felixstowe', 'Grays', 'Great Yarmouth',
    'Harlow', 'Hatfield', 'Hemel Hempstead', 'Hertford', 'Hitchin', 'Huntingdon', 'Ipswich', "King's Lynn",
    'Letchworth', 'Lowestoft', 'Luton', 'Norwich', 'Peterborough', 'Southend-on-Sea', 'St Albans', 'St Neots',
    'Stevenage', 'Watford', 'Welwyn Garden City', 'Wisbech', 'Witham',
  ]),
  Province(7, 'London', [
    'Barking and Dagenham', 'Barnet', 'Bexley', 'Brent', 'Bromley', 'Camden', 'City of London', 'Croydon', 'Ealing',
    'Enfield', 'Greenwich', 'Hackney', 'Hammersmith and Fulham', 'Haringey', 'Harrow', 'Havering', 'Hillingdon',
    'Hounslow', 'Islington', 'Kensington and Chelsea', 'Kingston upon Thames', 'Lambeth', 'Lewisham', 'Merton',
    'Newham', 'Redbridge', 'Richmond upon Thames', 'Southwark', 'Sutton', 'Tower Hamlets', 'Waltham Forest',
    'Wandsworth', 'Westminster',
  ]),
  Province(8, 'South East England', [
    'Abingdon', 'Aldershot', 'Andover', 'Ashford', 'Aylesbury', 'Banbury', 'Basingstoke', 'Bexhill-on-Sea',
    'Bicester', 'Bognor Regis', 'Bracknell', 'Brighton and Hove', 'Camberley', 'Canterbury', 'Chatham',
    'Chichester', 'Crawley', 'Dartford', 'Didcot', 'Dover', 'Eastbourne', 'Eastleigh', 'Epsom', 'Fareham',
    'Farnborough', 'Folkestone', 'Gillingham', 'Gosport', 'Gravesend', 'Guildford', 'Hastings', 'Havant',
    'Haywards Heath', 'High Wycombe', 'Horsham', 'Isle of Wight', 'Lewes', 'Littlehampton', 'Maidenhead',
    'Maidstone', 'Margate', 'Milton Keynes', 'Newbury', 'Oxford', 'Portsmouth', 'Ramsgate', 'Reading',
    'Reigate and Redhill', 'Rochester', 'Sevenoaks', 'Sittingbourne', 'Slough', 'Southampton', 'Staines-upon-Thames',
    'Tonbridge', 'Tunbridge Wells', 'Winchester', 'Windsor', 'Witney', 'Woking', 'Wokingham', 'Worthing',
  ]),
  Province(9, 'South West England', [
    'Barnstaple', 'Bath', 'Bodmin', 'Bournemouth', 'Bridgwater', 'Bristol', 'Camborne', 'Cheltenham', 'Chippenham',
    'Christchurch', 'Cirencester', 'Dorchester', 'Exeter', 'Exmouth', 'Falmouth', 'Frome', 'Gloucester',
    'Newquay', 'Newton Abbot', 'Paignton', 'Penzance', 'Plymouth', 'Poole', 'Redruth', 'Salisbury', 'St Austell',
    'Stroud', 'Swindon', 'Taunton', 'Tewkesbury', 'Torquay', 'Trowbridge', 'Truro', 'Wells', 'Weston-super-Mare',
    'Weymouth', 'Yeovil',
  ]),
  Province(10, 'Wales', [
    'Aberdare', 'Abergavenny', 'Aberystwyth', 'Bangor', 'Barry', 'Brecon', 'Bridgend', 'Caernarfon', 'Caerphilly',
    'Cardiff', 'Carmarthen', 'Colwyn Bay', 'Cwmbran', 'Ebbw Vale', 'Haverfordwest', 'Holyhead', 'Llandrindod Wells',
    'Llandudno', 'Llanelli', 'Merthyr Tydfil', 'Mold', 'Monmouth', 'Neath', 'Newport', 'Newtown', 'Pembroke',
    'Penarth', 'Pontypridd', 'Port Talbot', 'Rhyl', 'Swansea', 'Welshpool', 'Wrexham',
  ]),
  Province(11, 'Scotland', [
    'Aberdeen', 'Airdrie', 'Arbroath', 'Ayr', 'Bathgate', 'Clydebank', 'Coatbridge', 'Cumbernauld', 'Dumbarton',
    'Dumfries', 'Dundee', 'Dunfermline', 'East Kilbride', 'Edinburgh', 'Elgin', 'Falkirk', 'Fort William',
    'Galashiels', 'Glasgow', 'Glenrothes', 'Greenock', 'Hamilton', 'Inverness', 'Irvine', 'Kilmarnock', 'Kirkcaldy',
    'Kirkwall', 'Lerwick', 'Livingston', 'Montrose', 'Motherwell', 'Musselburgh', 'Oban', 'Paisley', 'Perth',
    'Peterhead', 'St Andrews', 'Stirling', 'Stornoway', 'Wishaw',
  ]),
  Province(12, 'Northern Ireland', [
    'Antrim', 'Armagh', 'Ballymena', 'Ballymoney', 'Banbridge', 'Bangor', 'Belfast', 'Carrickfergus', 'Coleraine',
    'Cookstown', 'Craigavon', 'Derry / Londonderry', 'Downpatrick', 'Dungannon', 'Enniskillen', 'Holywood', 'Larne',
    'Limavady', 'Lisburn', 'Lurgan', 'Magherafelt', 'Newry', 'Newtownabbey', 'Newtownards', 'Omagh', 'Portadown',
    'Strabane',
  ]),
];
