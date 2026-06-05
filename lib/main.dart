import 'package:flutter/material.dart';

void main() => runApp(const MyApp());
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const String appTitle = 'Flutter layout demo';
    return MaterialApp(
      title: appTitle,
      home: Scaffold(
        appBar: AppBar(title: const Text(appTitle)),
        body: const Center(
          
          child: SingleChildScrollView(
            child: Column(
              children: [
                ImageSection(image: 'images/1.jpg'),
                TitleSection(name: 'Isla Galapagos', location: 'Ecuador'),
                ButtonSection(),
                TextSection(description: 'Archipiélago volcánico famoso por sus especies endémicas que inspiraron la teoría de la evolución de Darwin. Aquí puedes nadar con tortugas marinas, observar iguanas marinas, pingüinos y los gigantescos tortugueros. Es un laboratorio viviente de la naturaleza, con playas de arena blanca y aguas cristalinas.'),

                ImageSection(image: 'images/2.jpg'),
                TitleSection(name: 'Mitad del Mundo ', location: 'Ecuador'),
                ButtonSection(),
                TextSection(description: 'Monumento que marca la línea ecuatorial, donde se divide el hemisferio norte del sur. Los visitantes pueden pararse con un pie en cada hemisferio y experimentar curiosos fenómenos como el agua girando en dirección opuesta al desagüe. El complejo incluye un museo etnográfico y exposiciones sobre las culturas indígenas.'),

                ImageSection(image: 'images/3.jpg'),
                TitleSection(name: 'Gran Muralla China', location: 'China'),
                ButtonSection(),
                TextSection(description: 'Imponente estructura de más de 21,000 kilómetros construida para proteger el imperio chino de invasiones nómadas. Construida durante más de 2,000 años, ofrece vistas espectaculares de montañas y valles. Las secciones más visitadas son Badaling y Mutianyu, cerca de Beijing.'),
                
                ImageSection(image: 'images/4.jpg'),
                TitleSection(name: 'Ciudad Prohibida', location: 'China'),
                ButtonSection(),
                TextSection(description: 'Palacio imperial de las dinastías Ming y Qing, ahora un museo que alberga la colección más grande de artefactos antiguos de China. Con 980 edificios y más de 9,000 habitaciones, es el complejo palaciego más grande del mundo. Sus techos dorados y muros rojos simbolizan el poder celestial del emperador.'),

                ImageSection(image: 'images/5.jpg'),
                TitleSection(name: 'Monte Fuji', location: 'Japón'),
                ButtonSection(),
                TextSection(description: 'Volcán activo y símbolo nacional de Japón, con una cima nevada perfectamente cónica que alcanza los 3,776 metros. Es un lugar sagrado en la religión sintoísta y Patrimonio de la Humanidad. Durante la primavera, los cerezos en flor en sus alrededores crean una postal icónica.'),

                ImageSection(image: 'images/6.jpg'),
                TitleSection(name: 'Fushimi Inari Taisha', location: 'Japón'),
                ButtonSection(),
                TextSection(description: 'Famoso santuario sintoísta con miles de puertas torii rojas (naranjas) que forman túneles a lo largo de un sendero hacia el monte Inari. Está dedicado a Inari, el dios del arroz y los negocios. Los zorros, considerados mensajeros divinos, aparecen en estatuas por todo el recinto.'),

                ImageSection(image: 'images/7.jpg'),
                TitleSection(name: 'Palacio Gyeongbokgung', location: 'Corea del Sur'),
                ButtonSection(),
                TextSection(description: 'Palacio real de la dinastía Joseon, ahora un museo que alberga la colección más grande de artefactos antiguos de Corea. Con 980 edificios y más de 9,000 habitaciones, es el complejo palaciego más grande del mundo. Sus techos dorados y muros rojos simbolizan el poder celestial del rey.El más grande y majestuoso de los cinco palacios reales de la dinastía Joseon. Con más de 600 años de historia, destaca por su arquitectura tradicional coreana y el cambio de guardia ceremonial. Incluye el Museo Nacional del Folclore Coreano y hermosos jardines con estanques.'),

                ImageSection(image: 'images/8.jpg'),
                TitleSection(name: 'Isla Jeju', location: 'Corea del Sur'),
                ButtonSection(),
                TextSection(description: 'Paraíso volcánico con paisajes únicos como el monte Hallasan (el pico más alto de Corea) y los tubos de lava de Manjanggul. Sus playas de arena blanca, cascadas y campos de flores de colza la convierten en destino de luna de miel. Es famosa por las mujeres buceadoras haenyeo.'),

                ImageSection(image: 'images/9.jpg'),
                TitleSection(name: 'Plaza Roja y Kremlin', location: 'Rusia'),
                ButtonSection(),
                TextSection(description: 'Corazón histórico y político de Rusia, donde destacan la Catedral de San Basilio con sus cúpulas en forma de cebolla de colores vibrantes. El Kremlin alberga palacios, catedrales y museos con tesoros de los zares. Es Patrimonio de la Humanidad y escenario de desfiles militares.'),

                ImageSection(image: 'images/10.jpg'),
                TitleSection(name: 'Bahía de Phang Nga', location: 'Rusia'),
                ButtonSection(),
                TextSection(description: 'Famosa por sus formaciones kársticas de piedra caliza que emergen verticalmente de aguas esmeralda. La "Isla James Bond" (Khao Phing Kan) apareció en la película El hombre de la pistola de oro. Se explora en kayak por cuevas, lagunas ocultas y manglares.'),
              
                ImageSection(image: 'images/11.jpg'),
                TitleSection(name: 'Wat Phra Kaew y Gran Palacio', location: 'Tailandia'),
                ButtonSection(),
                TextSection(description: 'El templo más sagrado de Tailandia, que alberga el Buda de Esmeralda tallado en una sola pieza de jade. El Gran Palacio, con sus techos dorados y chapiteles, fue la residencia real durante 150 años. Los murales del Ramakien (versión tailandesa del Ramayana) rodean todo el complejo.')
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class TitleSection extends StatelessWidget {
  const TitleSection({super.key, required this.name, required this.location});

  final String name;
  final String location;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            /*1*/
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /*2*/
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(location, style: TextStyle(color: Colors.grey[500])),
              ],
            ),
          ),
          /*3*/
          Icon(Icons.home, color: Colors.red[500]),
          const Text('41'),
          
          const FavoriteWidget(),
        ],
      ),
    );
  }
}

class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key});

  @override
  Widget build(BuildContext context) {
    final Color color = Theme.of(context).primaryColor;
    return SizedBox(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ButtonWithText(color: color, icon: Icons.call, label: 'CALL'),
          ButtonWithText(color: color, icon: Icons.near_me, label: 'ROUTE'),
          ButtonWithText(color: color, icon: Icons.share, label: 'SHARE'),
        ],
      ),
    );
  }

}

class ButtonWithText extends StatelessWidget {
  const ButtonWithText({
    super.key,
    required this.color,
    required this.icon,
    required this.label,
  });

  final Color color;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color),
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}

class TextSection extends StatelessWidget {
  const TextSection({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Text(description, softWrap: true),
    );
  }
}

class ImageSection extends StatelessWidget {
  const ImageSection({super.key, required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    //return Image.network(image, width: 600, height: 240, fit: BoxFit.cover);
    return Image.asset(image, width: 600, height: 240, fit: BoxFit.cover);
  }
}

class FavoriteWidget extends StatefulWidget {
  const FavoriteWidget({super.key});

  @override
  State<FavoriteWidget> createState() => _FavoriteWidgetState();
}

class _FavoriteWidgetState extends State<FavoriteWidget> {
  bool _isFavorited = true;
  int _favoriteCount = 41;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(0),
          child: IconButton(
            padding: const EdgeInsets.all(0),
            alignment: Alignment.center,
            icon: (_isFavorited
                ? const Icon(Icons.star)
                : const Icon(Icons.star_border)),
            color: Colors.red[500],
            onPressed: _toggleFavorite,
          ),
        ),
        SizedBox(width: 18, child: SizedBox(child: Text('$_favoriteCount'))),
      ],
    );
  }

  void _toggleFavorite() {
    setState(() {
      if (_isFavorited) {
        _favoriteCount -= 1;
        _isFavorited = false;
      } else {
        _favoriteCount += 1;
        _isFavorited = true;
      }
    });
  }

}

