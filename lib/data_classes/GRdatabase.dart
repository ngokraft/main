
import 'dart:async';

void mai(){
  lists.sort();
}

class GRlist {
  final String name;
  final String dateTime;
  final num amount;
  final String logo;

  GRlist(this.name, this.dateTime, this.amount, this.logo);

}

final List<GRlist> lists = [
  GRlist('Rahul Saksena', 'Jan 26, 2022 at 4:45 PM', 72000, 'assets/rahul-saxena.jpg'),


  GRlist('Rishab Panth', 'Jan 22, 2022 at 7:23 PM', 20999,'assets/Rishabh_Pant_resources1_16a4505f14f_large.jpg'),

  GRlist('Mike Tyson', 'Jan 15, 2022 at 8:01 PM', 1420, 'assets/mike-tyson.jpg'),

  GRlist('Bill Gates', 'Jan 12, 2022 at 9:45 PM', 4586, 'assets/1_cWI2wceyAGmTWt7wHb67hQ.jpeg'
  ),

  GRlist('Mahatma Gandhi', 'Jan 11, 2022 at 10:00 PM', 1500, 'assets/R (1).jpeg'),

  GRlist('Sania Mirza', 'Jan 10, 2022 at 10:29 PM', 2200, 'assets/Sania-Mirza-acebook-1024x1024.jpg'),

  GRlist('Modi', 'Jan 9, 2022 at 11:55 PM', 930, 'assets/R (2).jpeg'),

  GRlist('Rahul Saksena', 'Jan 26, 2022 at 4:45 PM', 70, 'assets/rahul-saxena.jpg'),

];


class GRstack  {
  final num rank;
  final num donatedAmount;
  final String lstDonated;

  GRstack(this.rank, this.donatedAmount, this.lstDonated);

}

final List<GRstack> stacks = [
  GRstack(345,985005,'Sunday 23 January 2023'),
];

class HSpics {
  final String pics;

  HSpics(this.pics);
}

final List<HSpics> hspics = [
  HSpics('https://images.unsplash.com/photo-1675578263435-7407fdb93b5f?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=764&q=80'),
  HSpics("https://images.unsplash.com/photo-1675578263435-7407fdb93b5f?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=764&q=80"),
  HSpics("https://images.unsplash.com/photo-1675578263435-7407fdb93b5f?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=764&q=80"),
  HSpics("https://images.unsplash.com/photo-1675578263435-7407fdb93b5f?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=764&q=80"),
  HSpics("https://images.unsplash.com/photo-1675578263435-7407fdb93b5f?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=764&q=80"),
];

class HScategories {
  final String categories;
  final num volunteersCount;
  HScategories(this.categories,this.volunteersCount);
}



final List<HScategories> hscat = [

  HScategories('Agriculture',872),
  HScategories('Animal Husbandry, Dairying  Fisheries',994),
  HScategories('Art & Culture',465),
  HScategories('Biotechnology',234),
  HScategories('Civic Issues',154),
  HScategories('Dalit Upliftment',331),
  HScategories('Differently Abled',400),
  HScategories('Disaster Management',5000),
  HScategories('Drinking Water',121),
  HScategories('Education & Literacy',654),
  HScategories('Aged/Elderly',454),
  HScategories('Environment & Forests',887),
  HScategories('Food Processing',556),
  HScategories('Health & Family Welfare',546),
  HScategories('HIV/AIDS',453),
  HScategories('Human Rights',112),
  HScategories('Information & Communication Technology',332),
  HScategories("Labour & Employment",110),
  HScategories('Land Resources',32),
  HScategories('Legal Awarness & Aid',321),
  HScategories('Micro Finance (SHGs)',465),
  HScategories('Micro Small and Medium Enterprises',123),
  HScategories('Minority Issues',589),
  HScategories('New & Renewable Energy',665),
  HScategories('Nutrition',337),
  HScategories('Panchayati Raj',566),
  HScategories('Prisoner\'s Issues',379),
  HScategories('Right to Information & Advocacy',546),
  HScategories('Rural Development & Poverty Alleviation',454),
  HScategories('Science & Technology',389),
  HScategories('Scientific & Industrial Research',798),
  HScategories('Sports',6000),
  HScategories('Tourism',691) ,
  HScategories('Tribal Affairs',22),
  HScategories('Urban Development & Poverty Alleviation',31),
  HScategories('Vocational Training',9000),
  HScategories('Water Resources',80),
  HScategories('Women\'s Development & Empowerment',566),
  HScategories('Youth Affairs',46),
  HScategories('Any Other',12),
  HScategories('Skill Development',32),

];



class HSwidget {
  final num volunteersCount;
  final String location;
  final num followers;
  final String kraftType;
  final String logoOfKraft;
  final String nameOfKraft;
  final String bgImage;
  final bool isfollowed;

  HSwidget(this.volunteersCount, this.location, this.followers, this.kraftType, this.logoOfKraft, this.nameOfKraft, this.bgImage, this.isfollowed);

  // StreamController<List<HSwidget>> _hsWidgetController = StreamController<List<HSwidget>>();
}

final List<HSwidget> hswid = [
  HSwidget(8067, "Bhimtal Near Graphic Era Hill University",4531 , "NGO", "assets/Cheers.png", "Swayam Hindustava Foundations","assets/image_02.jpg",true),
  HSwidget(8067, "Saharanpur Rajendra Chowk near PNB",7856 , "Organisation", "assets/Cheers.png", "Swayam Hindustava Foundations","assets/image_02.jpg",true),
  HSwidget(8067, "Chandiagrh Pratap Nagar near mall road",90 , "Student", "assets/Cheers.png", "Swaym Hindustava Foundations","assets/image_02.jpg",false),
  HSwidget(8067, "Chandiagrh Pratap Nagar near mall road",990 , "Student", "assets/Cheers.png", "Swayam Hindustava Foundations","assets/image_02.jpg",false),
  HSwidget(8067, "Chandiagrh Pratap Nagar near mall road",990 , "Student", "assets/Cheers.png", "Swayam Hindustava Foundations","assets/image_02.jpg",true),
  HSwidget(8067, "Chandiagrh Pratap Nagar near mall road",990 , "Student", "assets/1_cWI2wceyAGmTWt7wHb67hQ.jpeg", "Swayam Hindustava Foundations","assets/image_02.jpg",false),
];


class DNwidget {
  final num currentDNAmount;
  final num totalDNAmount;
  final String kraftType;
  final String nameOfKraft;
  final String  projectsToBe;
  final num followers;
  final num netVolunteers;

  DNwidget(this.currentDNAmount, this.totalDNAmount, this.kraftType, this.nameOfKraft, this.projectsToBe, this.followers, this.netVolunteers);

}

final List<DNwidget> dnwidget = [
  DNwidget(598300, 500000000, "NGO", "Andhrah Foundation Nanital Expo 2023", "We need this money to serve the meales for the poors,We need this money to serve the meales for the poors,We need this money to serve the meales for the poors,We need this money to serve the meales for the poors,We need this money to serve the meales for the poors,We need this money to serve the meales for the poors,", 290000, 7800),
  DNwidget(7890, 8965652, "Organisation", "Swagatam Foundation energetic experience", "We need this money to serve the meales for the poors,We need this money to serve the meales for the poors,We need this money to serve the meales for the poors,We need this money to serve the meales for the poors,We need this money to serve the meales for the poors,We need this money to serve the meales for the poors,", 786221, 8530),
];

final List <String> tabs = [
  'Agriculture',
  'Animal Husbandry, Dairying  Fisheries',
  'Art & Culture',
  'Biotechnology',
  'Civic Issues',
  'Dalit Upliftment',
  'Differently Abled',
  'Disaster Management',
  'Drinking Water',
  'Education & Literacy',
  'Aged/Elderly',
  'Environment & Forests',
  'Food Processing',
  'Health & Family Welfare',
  'HIV/AIDS',
  'Human Rights',
  'Information & Communication Technology',
  "Labour & Employment",
  'Land Resources',
  'Legal Awarness & Aid',
  'Micro Finance (SHGs)',
  'Micro Small and Medium Enterprises',
  'Minority Issues',
  'New & Renewable Energy',
  'Nutrition',
  'Panchayati Raj',
  'Prisoner\'s Issues',
  'Right to Information & Advocacy',
  'Rural Development & Poverty Alleviation',
  'Science & Technology',
  'Scientific & Industrial Research',
  'Sports',
  'Tourism',
  'Tribal Affairs',
  'Urban Development & Poverty Alleviation',
  'Vocational Training',
  'Water Resources',
  'Women\'s Development & Empowerment',
  'Youth Affairs',
  'Any Other',
  'Skill Development',
];

