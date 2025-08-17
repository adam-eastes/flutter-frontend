class CableStandards {
  static const List<String> materials = [
    'Copper',
    'Tinned Copper',
    'Aluminium',
    'Bare Copper',
    'Annealed Copper',
    'Hard-Drawn Copper',
    'Multistrand Copper',
    'Solid Copper',
    'Sector Shaped Aluminium',
    'Compact Stranded Aluminium',
  ];

  static const List<String> insulationClasses = [
    'PVC (V-75)',
    'PVC (V-90)',
    'XLPE (90°C)',
    'XLPE (110°C)',
    'EPR',
    'HEPR',
    'Rubber',
    'Silicone Rubber',
    'Teflon (PTFE)',
    'PE',
    'HFS-110',
    'LSF (Low Smoke Fume)',
    'LSZH (Low Smoke Zero Halogen)',
  ];

  static const List<String> sheaths = [
    'PVC',
    'HD PVC',
    'LSZH',
    'PE',
    'HDPE',
    'Rubber',
    'Neoprene',
    'Polyurethane (PUR)',
    'Metallic Braid',
    'HFS-110',
    'Nylon (PA)',
    'Polyester Tape',
  ];

  static const List<String> screens = [
    'None',
    'Aluminium Foil',
    'Copper Braid',
    'Tinned Copper Braid',
    'Aluminium Tape + Drain Wire',
    'Collective Screen',
    'Overall Screen',
    'Individual + Overall Screen',
    'Shielded Twisted Pair (STP)',
  ];

  static const List<String> sizes = [
    '0.5mm²',
    '0.75mm²',
    '1.0mm²',
    '1.5mm²',
    '2.5mm²',
    '4mm²',
    '6mm²',
    '10mm²',
    '16mm²',
    '25mm²',
    '35mm²',
    '50mm²',
    '70mm²',
    '95mm²',
    '120mm²',
    '150mm²',
    '185mm²',
    '240mm²',
    '300mm²',
    '400mm²',
    '500mm²',
    '630mm²',
  ];

 static const List<String> cores = [
  '1C',
  '2C',
  '2C+E',
  '3C',
  '3C+E',
  '4C',
  '4C+E',
  '5C',
  '5C+E',
  '6C',
  '7C',
  '8C',
  '10C',
  '12C',
  '14C',
  '19C',
  '24C',
  '27C',
  '30C',
  '37C',
  '48C',
  '61C',
  '1pr',
  '2pr',
  '3pr',
  '4pr',
  '1pr+S',
  '2pr+S',
  '4pr+S',
  '1tr',
  '2tr',
  '1tr+S',
  'E',
];


  static const List<String> voltageRatings = [
    '300/500V',
    '450/750V',
    '600/1000V',
    '0.6/1kV',
    '1.9/3.3kV',
    '3.8/6.6kV',
    '6.35/11kV',
    '8.7/15kV',
    '12.7/22kV',
    '19/33kV',
    '66kV',
  ];

  static const List<String> temperatureRatings = [
    '75°C',
    '90°C',
    '105°C',
    '110°C',
    '125°C',
    '150°C',
    '180°C',
    '200°C+',
  ];

  static const List<String> cableTypes = [
    'TPS (Twin & Earth)',
    'SDI (Single Core Double Insulated)',
    'Multicore Power',
    'Flat TPS',
    'Circular Multicore',
    'Control Cable',
    'Instrumentation Cable',
    'VSD Cable',
    'Data Cable (CAT5e/CAT6)',
    'Fire Rated Cable (WS52W / 2HR)',
    'Underground Power Cable',
    'Overhead (AAC/ACSR/ABC)',
    'Steel Wire Armoured (SWA)',
    'Flexible Cable (Flex)',
    'Solar PV Cable',
    'Coaxial Cable',
    'Thermocouple Cable',
  ];
}
class CableProfile {
  final String name;
  final String type;
  final List<String> validMaterials;
  final List<String> validInsulation;
  final List<String> validSheaths;
  final List<String> validScreens;
  final List<String> validVoltages;
  final List<String> validTemperatures;

  const CableProfile({
    required this.name,
    required this.type,
    required this.validMaterials,
    required this.validInsulation,
    required this.validSheaths,
    required this.validScreens,
    required this.validVoltages,
    required this.validTemperatures,
  });
}

const List<CableProfile> cableProfiles = [

  CableProfile(
    name: 'TPS (Twin and Earth)',
    type: 'TPS',
    validMaterials: ['Copper'],
    validInsulation: ['PVC (V-75)', 'PVC (V-90)'],
    validSheaths: ['PVC'],
    validScreens: ['None'],
    validVoltages: ['450/750V', '600/1000V'],
    validTemperatures: ['75°C', '90°C'],
  ),

  CableProfile(
    name: 'SDI (Single Core Double Insulated)',
    type: 'SDI',
    validMaterials: ['Copper', 'Aluminium'],
    validInsulation: ['XLPE (90°C)', 'XLPE (110°C)'],
    validSheaths: ['PVC', 'LSZH'],
    validScreens: ['None'],
    validVoltages: ['0.6/1kV', '1.9/3.3kV'],
    validTemperatures: ['90°C', '110°C'],
  ),

  CableProfile(
    name: 'VSD (Variable Speed Drive Cable)',
    type: 'VSD Cable',
    validMaterials: ['Tinned Copper', 'Copper'],
    validInsulation: ['XLPE (90°C)', 'XLPE (110°C)'],
    validSheaths: ['PVC', 'LSZH'],
    validScreens: ['Copper Braid', 'Individual + Overall Screen'],
    validVoltages: ['0.6/1kV'],
    validTemperatures: ['90°C', '110°C'],
  ),

  CableProfile(
    name: 'Control Cable',
    type: 'Control Cable',
    validMaterials: ['Copper', 'Aluminium'],
    validInsulation: ['PVC (V-90)', 'XLPE (90°C)'],
    validSheaths: ['PVC', 'LSZH'],
    validScreens: ['None', 'Copper Braid'],
    validVoltages: ['0.6/1kV'],
    validTemperatures: ['90°C'],
  ),

  CableProfile(
    name: 'Instrumentation Cable (Shielded)',
    type: 'Instrumentation Cable',
    validMaterials: ['Tinned Copper'],
    validInsulation: ['XLPE (90°C)', 'PVC (V-90)'],
    validSheaths: ['LSZH', 'PE'],
    validScreens: ['Overall Screen', 'Individual + Overall Screen'],
    validVoltages: ['300/500V'],
    validTemperatures: ['90°C'],
  ),

  CableProfile(
    name: 'Fire Rated Cable (AS/NZS 3013)',
    type: 'Fire Rated',
    validMaterials: ['Copper'],
    validInsulation: ['XLPE (110°C)', 'Mica Tape'],
    validSheaths: ['LSZH', 'PVC'],
    validScreens: ['None', 'Foil'],
    validVoltages: ['0.6/1kV'],
    validTemperatures: ['110°C', '150°C'],
  ),

  CableProfile(
    name: 'Solar PV Cable',
    type: 'Solar PV',
    validMaterials: ['Tinned Copper'],
    validInsulation: ['XLPE (110°C)', 'Rubber'],
    validSheaths: ['LSZH', 'Rubber'],
    validScreens: ['None'],
    validVoltages: ['0.6/1kV', '1.5kV DC'],
    validTemperatures: ['90°C', '110°C'],
  ),

  CableProfile(
    name: 'Armoured HV Cable (SWA)',
    type: 'HV Armoured',
    validMaterials: ['Copper', 'Aluminium'],
    validInsulation: ['XLPE (110°C)'],
    validSheaths: ['PVC', 'HDPE'],
    validScreens: ['Copper Braid', 'None'],
    validVoltages: ['6.35/11kV', '12.7/22kV', '19/33kV'],
    validTemperatures: ['110°C'],
  ),

    CableProfile(
    name: 'Flat TPS (Twin and Earth)',
    type: 'Flat TPS',
    validMaterials: ['Copper'],
    validInsulation: ['PVC (V-75)', 'PVC (V-90)'],
    validSheaths: ['PVC'],
    validScreens: ['None'],
    validVoltages: ['450/750V', '600/1000V'],
    validTemperatures: ['75°C', '90°C'],
  ),

  CableProfile(
    name: 'Circular Multicore Cable',
    type: 'Circular Multicore',
    validMaterials: ['Copper'],
    validInsulation: ['PVC (V-90)', 'XLPE (90°C)'],
    validSheaths: ['PVC', 'LSZH'],
    validScreens: ['None', 'Copper Braid'],
    validVoltages: ['0.6/1kV'],
    validTemperatures: ['90°C'],
  ),

  CableProfile(
    name: 'Data Cable (CAT5e / CAT6)',
    type: 'Data Cable',
    validMaterials: ['Copper'],
    validInsulation: ['PE', 'PVC (V-90)'],
    validSheaths: ['PVC', 'LSZH'],
    validScreens: ['Shielded Twisted Pair (STP)', 'None'],
    validVoltages: ['100V (Typical)'],
    validTemperatures: ['75°C', '90°C'],
  ),

  CableProfile(
    name: 'Underground Power Cable',
    type: 'Underground Power',
    validMaterials: ['Copper', 'Aluminium'],
    validInsulation: ['XLPE (90°C)', 'XLPE (110°C)'],
    validSheaths: ['HDPE', 'PVC'],
    validScreens: ['None', 'Copper Braid'],
    validVoltages: ['0.6/1kV', '11kV', '22kV'],
    validTemperatures: ['90°C', '110°C'],
  ),

  CableProfile(
    name: 'Overhead Cable (AAC/ACSR/ABC)',
    type: 'Overhead',
    validMaterials: ['Aluminium', 'Sector Shaped Aluminium'],
    validInsulation: ['None', 'XLPE (90°C)'],
    validSheaths: ['None', 'HDPE'],
    validScreens: ['None'],
    validVoltages: ['0.6/1kV', '11kV', '22kV'],
    validTemperatures: ['90°C'],
  ),

  CableProfile(
    name: 'Flexible Cable (Flex)',
    type: 'Flexible Cable',
    validMaterials: ['Multistrand Copper', 'Tinned Copper'],
    validInsulation: ['Rubber', 'PVC (V-90)'],
    validSheaths: ['Rubber', 'PVC', 'Neoprene'],
    validScreens: ['None'],
    validVoltages: ['300/500V', '450/750V'],
    validTemperatures: ['90°C', '105°C'],
  ),

  CableProfile(
    name: 'Coaxial Cable',
    type: 'Coaxial',
    validMaterials: ['Copper', 'Tinned Copper'],
    validInsulation: ['PE', 'Teflon (PTFE)'],
    validSheaths: ['PVC', 'LSZH'],
    validScreens: ['Copper Braid', 'Aluminium Foil'],
    validVoltages: ['75V (Typical)'],
    validTemperatures: ['75°C', '105°C'],
  ),

  CableProfile(
    name: 'Thermocouple Cable',
    type: 'Thermocouple',
    validMaterials: ['Tinned Copper', 'Special Alloy'],
    validInsulation: ['Teflon (PTFE)', 'Silicone Rubber'],
    validSheaths: ['PVC', 'Teflon (PTFE)'],
    validScreens: ['None', 'Foil'],
    validVoltages: ['Low Voltage (Instrument Use)'],
    validTemperatures: ['180°C', '200°C+'],
  ),


];
