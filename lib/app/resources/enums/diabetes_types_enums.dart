enum DiabetesTypes { type1, type2, gestational, other }

extension DiabetesTypesX on DiabetesTypes {
  String get label {
    switch (this) {
      case DiabetesTypes.type1:
        return "Type 1";
      case DiabetesTypes.type2:
        return "Type 2";
      case DiabetesTypes.gestational:
        return "Gestational";
      default:
        return "Other";
    }
  }
}
