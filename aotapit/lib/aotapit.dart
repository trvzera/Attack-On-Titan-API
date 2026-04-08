class Personagem {
  String name;
  String gender;
  dynamic age;
  String residence;
  String occupation;

  Personagem(this.name, this.gender, this.age, this.residence, this.occupation);

  void exibirDetalhes() {
    print(
        '🏛️ Personagem: $name | 🧬 Gênero: $gender | 🎇 Idade: $age | 📍 Residencia: $residence | 🧤 Ocupação: $occupation');
    print('--------------------------------------------------');
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'gender': gender,
      'age': age,
      'residence': residence,
      'occupation': occupation
    };
  }
}
