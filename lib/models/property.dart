class Property {
  final String id;
  final String title;
  final String type; // PG, Rental, Hostel, Studio
  final double rating;
  final String location;
  final double price;
  final List<String> amenities;
  final String imageUrl;
  final bool isAvailable;
  final String genderPreference; // Boys, Girls, Unisex
  final String occupancy; // Single, Double, Triple
  final String description;
  final String bedsLeftMessage;
  final Map<String, double> roomTypes; // e.g., {"Double Sharing": 12000, "Single Room": 18000 (sold out)}
  final List<String> roomDetails; // e.g., ["Attached Washroom", "Food Included"]

  Property({
    required this.id,
    required this.title,
    required this.type,
    required this.rating,
    required this.location,
    required this.price,
    required this.amenities,
    required this.imageUrl,
    this.isAvailable = true,
    this.genderPreference = "Unisex",
    this.occupancy = "Single",
    this.description = "",
    this.bedsLeftMessage = "",
    this.roomTypes = const {},
    this.roomDetails = const [],
  });
}

final List<Property> mockProperties = [
  Property(
    id: "prop_1",
    title: "Lavender Heights",
    type: "PG",
    rating: 4.8,
    location: "Koramangala, Bangalore",
    price: 8500,
    amenities: ["WiFi", "AC", "Meals"],
    imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuDAEfjgdZIO90onyZHm67iFH9bgeqy_YUxmwvyEruvuJO6qaVJ0f1emA9szt4cdTRTtpkDjdBfB-CGQplwqv1eOxdRzHVRJsw1JtXlHcqLho0xqzTg-7kKcwqk96OHdfXBqe35c2U7khFd2k87j_1cQKNOODEWnup9yK8xnepMItv9rP7vU66NFTLGVMfexBjuNgRy6xA2_M15Jr5pUiQe7yKyQbBZmkEHOpp8gdIy9jFPB2Ljs_UjCUzcyBnpMG9K_XSTlaRHN9nca",
    isAvailable: true,
    genderPreference: "Unisex",
    occupancy: "Double",
    description: "Serene PG with high-speed internet, regular sanitization, and delicious home-style meals. Fits student and young professional lifestyles.",
    bedsLeftMessage: "4 Beds Left",
    roomTypes: {"Double Sharing": 8500, "Single Room": 13000},
    roomDetails: ["Attached Washroom", "Daily Housekeeping", "2 Meals Included"],
  ),
  Property(
    id: "prop_2",
    title: "Indigo Suites",
    type: "Rental",
    rating: 4.9,
    location: "HSR Layout, Bangalore",
    price: 18000,
    amenities: ["1 BHK", "Furnished", "WiFi", "Gym"],
    imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuCxgnWSkWOkCbOldhp6kjU80zN3fVb2XH7zffZqkeCRHy0St5fUF4v9doy1ajkuaCkH92XugWAMgLcxOTcSYaS6qZ_G1somZzbuVH3L-cjrAX6rZT5pKyuVYEuielyb65DTXLoBDLZz5ap88Yt0rECqkXzXb7ud8n-2o3NHRLiS_WRJXrHHdHAvtzKGhBkFI-3pEHTvYPZuebc8HwzZz6VHkEIW7JP2WXXX52CbfYl-TPzzNStZYQaxEDLmhaAMOvtY86HBr2qMnfG4",
    isAvailable: true,
    genderPreference: "Unisex",
    occupancy: "Single",
    description: "Premium fully furnished 1 BHK apartment situated in a quiet residential area of HSR Layout. Ideal for couples and tech professionals.",
    bedsLeftMessage: "1 Unit Left",
    roomTypes: {"1 BHK Apartment": 18000},
    roomDetails: ["Private Kitchen", "Balcony", "24/7 Security"],
  ),
  Property(
    id: "prop_3",
    title: "Elite Boys PG",
    type: "Boys PG",
    rating: 4.8,
    location: "12th Cross, Indiranagar, Bangalore",
    price: 12000,
    amenities: ["WiFi", "AC", "Laundry", "CCTV", "Meals"],
    imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuCQir_daiP-vqrLXPW-ieRcN_ELb5B4bpTnK-OCHM7nwxVOEydD_c6qzUO-PlhIHKP1XtXeT3RBg2QEZGCC1YrbCPf-fxWRlyzXsYzheCuurWboMDKFAcXi_r3SZPv0-4buNFqerEdjn97di3MKUl_JKvwN9SLOiFUNAl3k3S1a7WG2sDm884NcTnlw6FpcFWzaQkQRGWl5kBdEveDYCQpe3tT7QLagvigAKpd_Khz_5b56cY4PGihY2_-akW2D-sm5wHaxdqkBbvBf",
    isAvailable: true,
    genderPreference: "Boys",
    occupancy: "Double",
    description: "Premium co-living space designed for modern professionals and students. Located in the heart of Indiranagar, offering easy access to tech parks and public transport. Features daily housekeeping, nutritious meals, and a vibrant community lounge.",
    bedsLeftMessage: "3 Beds Left",
    roomTypes: {"Double Sharing": 12000, "Single Room": 18000}, // Single Room is Sold Out in mock representation
    roomDetails: ["Attached Washroom", "Food Included (2 meals)", "High-Speed Wi-Fi", "Lounge Access"],
  ),
  Property(
    id: "prop_4",
    title: "The Urban Nest PG",
    type: "PG",
    rating: 4.7,
    location: "1st Block, Koramangala, Bangalore",
    price: 11500,
    amenities: ["WiFi", "AC", "Meals"],
    imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuCV-8AzNLY715yB0XrSOJ2LtWIPvxKHqDkMOcxOmEQH2QU7cmrvHZ6J4ubSezYjXCkEY78wLBilcjr5npOuZcy5qBJcC7jJz5fXo_6-I9lSiMT23M3FvjdMi3R-v2fvsUWj4cQWHSiaDdgJOmd6tD3l0q2nUlmp0H8eWz_vFa0v3WwLW6vVSx2vmqa-CX-zWmE6miyTVK368xpxxHzshFAI4wkKBB9mABaM_XIt1MyhbQhaHcietK-z4GmI_UImFjPk3pknCFHFNBj6",
    isAvailable: true,
    genderPreference: "Boys",
    occupancy: "Double",
    description: "Modern minimalist PG for young executives. Prime location with a host of amenities including unlimited Wi-Fi and daily housekeeping.",
    bedsLeftMessage: "5 Beds Left",
    roomTypes: {"Double Sharing": 11500, "Triple Sharing": 9500},
    roomDetails: ["Common Lounge", "Gym Membership", "Power Backup"],
  ),
  Property(
    id: "prop_5",
    title: "Serenity Premium Studios",
    type: "Studio",
    rating: 4.9,
    location: "4th Block, Koramangala, Bangalore",
    price: 15500,
    amenities: ["Private Bath", "Gym", "Balcony", "WiFi"],
    imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuBDPVFdHAnjA7NFFr_ox5FzvYSAntcQTY5UE9ZOZNrOcbWFrOhD4te_9Q7OTFS2wmwJVugR3ZuXsc2NcqJ3EKCprpjC8vdsQGWjGEF_SmPoufP9V6pNlVf-mFq8eiNk_uF7N5bxNOBYp4VwTDKtUlUyTTIuKR2WKyuni96hxyS_b-NLY-YlBtP54sQAORXNbWgMNmrxLW_fSMDUTpc7bq0EpYECY6OLdpEI2edrDOUaePnLb8Efj4i1gd9p-rioCvtYgFp2M_8CEele",
    isAvailable: true,
    genderPreference: "Unisex",
    occupancy: "Single",
    description: "Upscale studio apartments featuring contemporary design, private balconies, and shared high-end amenities including a fully equipped rooftop gym.",
    bedsLeftMessage: "2 Studios Left",
    roomTypes: {"Studio Single": 15500},
    roomDetails: ["Rooftop Lounge", "Private Bathroom", "Underground Parking"],
  ),
  Property(
    id: "prop_6",
    title: "Green Leaf Hostel",
    type: "Hostel",
    rating: 4.5,
    location: "Sony World Signal, Bangalore",
    price: 9000,
    amenities: ["Meals", "Laundry", "WiFi"],
    imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuCNkmRdqBAg1b18yphSzoKHW5TXfE6vnvINLPF0npr6N7TiCcCR5TJxYfEM2-n1NHPSmpz_17JoV3EGaqtaNI-1TsILnKeJffYTowXN0L3WVSA8Yp8wE5CnQUEbxiVOMMNRN12izWO6OrSTPjoOSM9ujasNUEX3JC8GaUIZPLeHQmRG9-SsHLGvuS7JhMn13mVWu1owALqN1bbgYMxPTVMQpasCeKAPNsB7dOnEZRw1_O6Jmm8rawqEVkha0X540-2BxWtb4l6zvjty",
    isAvailable: true,
    genderPreference: "Unisex",
    occupancy: "Triple",
    description: "A comfortable, budget-friendly hostel designed for students, offering shared dorm rooms and collaborative study spaces.",
    bedsLeftMessage: "8 Beds Left",
    roomTypes: {"Triple Sharing": 9000, "Four Sharing": 7500},
    roomDetails: ["Shared Study Hall", "Meals Included", "Laundry Service"],
  ),
];
