import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() => runApp(const DisneyPlusStyleApp());

class DisneyPlusStyleApp extends StatelessWidget {
  const DisneyPlusStyleApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF0A74DC),
      brightness: Brightness.dark,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Disney+ Styled Landing',
      theme: ThemeData(
        colorScheme: colorScheme,
        textTheme: GoogleFonts.dmSansTextTheme(ThemeData.dark().textTheme)
            .apply(bodyColor: Colors.white, displayColor: Colors.white),
        useMaterial3: true,
      ),
      home: const LandingPage(),
    );
  }
}

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.black.withOpacity(0.3),
        elevation: 0,
        centerTitle: false,
        title: Text(
          'Disney+',
          style: GoogleFonts.dmSans(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            child: Text(
              'INICIAR SESIÓN',
              style: GoogleFonts.dmSans(
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
              ),
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF040814),
              Color(0xFF0B1522),
              Color(0xFF040814),
            ],
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: const [
              _HeroSection(),
              _BrandsRow(),
              _CatalogSection(),
              _FeatureRows(),
              _Footer(),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Container(
      height: size.height * 0.90,
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: const NetworkImage(
            'https://prod-ripcut-delivery.disney-plus.net/v1/variant/disney/4F39B7E16726ECF419DD7C49E011DD95099AA20C962B0B10AA1881A70661CE45/scale?width=1920&aspectRatio=1.78&format=jpeg',
          ),
          fit: BoxFit.cover,
          alignment: Alignment.center,
          colorFilter: ColorFilter.mode(
            Colors.black.withOpacity(0.5),
            BlendMode.darken,
          ),
        ),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1180),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF0A74DC).withOpacity(0.2),
                    const Color(0xFF0A74DC).withOpacity(0.1),
                  ],
                ),
                borderRadius: BorderRadius.circular(50),
                border: Border.all(
                  color: const Color(0xFF0A74DC).withOpacity(0.3),
                  width: 1.5,
                ),
              ),
              child: Text(
                'ESTRENO DESTACADO',
                style: GoogleFonts.dmSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                  color: const Color(0xFF0A74DC).withOpacity(0.9),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Disney+',
              textAlign: TextAlign.center,
              style: GoogleFonts.dmSans(
                fontSize: 72,
                fontWeight: FontWeight.w900,
                letterSpacing: -1.5,
                shadows: [
                  Shadow(
                    color: Colors.black.withOpacity(0.5),
                    offset: const Offset(0, 4),
                    blurRadius: 12,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Las mejores historias, todas en un solo lugar.',
              textAlign: TextAlign.center,
              style: GoogleFonts.dmSans(
                fontSize: 24,
                height: 1.4,
                fontWeight: FontWeight.w500,
                shadows: [
                  Shadow(
                    color: Colors.black.withOpacity(0.7),
                    offset: const Offset(0, 2),
                    blurRadius: 8,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Wrap(
              spacing: 16,
              runSpacing: 16,
              alignment: WrapAlignment.center,
              children: [
                _PrimaryCTA(
                  label: 'SUSCRÍBETE AHORA',
                  onPressed: () {},
                ),
                _SecondaryCTA(
                  label: 'EXPLORAR CONTENIDO',
                  onPressed: () {},
                ),
              ],
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.4),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: Colors.white.withOpacity(0.1),
                ),
              ),
              child: Text(
                'Disney • Pixar • Marvel • Star Wars • National Geographic',
                textAlign: TextAlign.center,
                style: GoogleFonts.dmSans(
                  fontSize: 14,
                  color: Colors.white.withOpacity(0.9),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PrimaryCTA extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  const _PrimaryCTA({required this.label, required this.onPressed});

  @override
  State<_PrimaryCTA> createState() => _PrimaryCTAState();
}

class _PrimaryCTAState extends State<_PrimaryCTA> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.identity()..scale(_isHovered ? 1.05 : 1.0),
        child: ElevatedButton(
          style: ButtonStyle(
            padding: WidgetStateProperty.all(
              const EdgeInsets.symmetric(horizontal: 32, vertical: 18),
            ),
            shape: WidgetStateProperty.all(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
            ),
            backgroundColor: WidgetStateProperty.all(const Color(0xFF0A74DC)),
            elevation: WidgetStateProperty.all(8),
            shadowColor: WidgetStateProperty.all(
              const Color(0xFF0A74DC).withOpacity(0.5),
            ),
          ),
          onPressed: widget.onPressed,
          child: Text(
            widget.label,
            style: GoogleFonts.dmSans(
              fontWeight: FontWeight.w800,
              letterSpacing: 1,
              fontSize: 15,
            ),
          ),
        ),
      ),
    );
  }
}

class _SecondaryCTA extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  const _SecondaryCTA({required this.label, required this.onPressed});

  @override
  State<_SecondaryCTA> createState() => _SecondaryCTAState();
}

class _SecondaryCTAState extends State<_SecondaryCTA> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        child: OutlinedButton(
          style: ButtonStyle(
            side: WidgetStateProperty.all(
              BorderSide(
                color: _isHovered ? Colors.white : Colors.white70,
                width: 2,
              ),
            ),
            padding: WidgetStateProperty.all(
              const EdgeInsets.symmetric(horizontal: 32, vertical: 18),
            ),
            shape: WidgetStateProperty.all(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
            ),
            backgroundColor: WidgetStateProperty.all(
              _isHovered ? Colors.white.withOpacity(0.1) : Colors.transparent,
            ),
            foregroundColor: WidgetStateProperty.all(Colors.white),
          ),
          onPressed: widget.onPressed,
          child: Text(
            widget.label,
            style: GoogleFonts.dmSans(
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
              fontSize: 15,
            ),
          ),
        ),
      ),
    );
  }
}

class _BrandsRow extends StatelessWidget {
  const _BrandsRow();

  @override
  Widget build(BuildContext context) {
    final brands = [
      'https://static-assets.bamgrid.com/product/disneyplus/images/disney.91e7e44e1e7b3564e5a95d79d088bd6d.png',
      'https://static-assets.bamgrid.com/product/disneyplus/images/pixar.21b7c17e4e40474250a7f71c30027c0a.png',
      'https://static-assets.bamgrid.com/product/disneyplus/images/marvel.ae1934fdc3c5a2efe9b6bf1c0c4f98c2.png',
      'https://static-assets.bamgrid.com/product/disneyplus/images/starwars.e6e9c6e4e93c8e2c5e5c0c3e6b9e9e2c.png',
      'https://static-assets.bamgrid.com/product/disneyplus/images/national-geographic.a0a5f8a7cf3b5e5a5b5a5b5a5b5a5b5a.png',
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 20),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1180),
        child: Wrap(
          runSpacing: 16,
          spacing: 20,
          alignment: WrapAlignment.center,
          children: brands.map((url) => _BrandCard(imageUrl: url)).toList(),
        ),
      ),
    );
  }
}

class _BrandCard extends StatefulWidget {
  final String imageUrl;
  const _BrandCard({required this.imageUrl});

  @override
  State<_BrandCard> createState() => _BrandCardState();
}

class _BrandCardState extends State<_BrandCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: 180,
        height: 100,
        transform: Matrix4.identity()
          ..translate(0.0, _isHovered ? -8.0 : 0.0)
          ..scale(_isHovered ? 1.05 : 1.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [
              const Color(0xFF1A2332).withOpacity(_isHovered ? 0.9 : 0.7),
              const Color(0xFF0F1825).withOpacity(_isHovered ? 0.9 : 0.7),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(_isHovered ? 0.6 : 0.4),
              blurRadius: _isHovered ? 16 : 8,
              offset: Offset(0, _isHovered ? 8 : 4),
            ),
            if (_isHovered)
              BoxShadow(
                color: Colors.white.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 0),
              ),
          ],
          border: Border.all(
            color: Colors.white.withOpacity(_isHovered ? 0.2 : 0.08),
            width: _isHovered ? 2 : 1,
          ),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {},
            borderRadius: BorderRadius.circular(12),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Image.network(
                  widget.imageUrl,
                  height: 52,
                  fit: BoxFit.contain,
                  filterQuality: FilterQuality.high,
                  errorBuilder: (_, __, ___) => Container(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CatalogSection extends StatelessWidget {
  const _CatalogSection();

  @override
  Widget build(BuildContext context) {
    final posters = [
      ('https://lumiere-a.akamaihd.net/v1/images/p_encanto_21644_v2_bb7f0ae4.jpeg', 'Encanto'),
      ('https://lumiere-a.akamaihd.net/v1/images/p_frozen_2_21807_afed8488.jpeg', 'Frozen II'),
      ('https://lumiere-a.akamaihd.net/v1/images/p_toystory4_19753_3d8d929f.jpeg', 'Toy Story 4'),
      ('https://lumiere-a.akamaihd.net/v1/images/p_blackpanther_19754_4ac13f07.jpeg', 'Black Panther'),
      ('https://lumiere-a.akamaihd.net/v1/images/p_avengersendgame_19751_e14a0104.jpeg', 'Avengers: Endgame'),
      ('https://lumiere-a.akamaihd.net/v1/images/p_theavengers_19751_397f24f0.jpeg', 'The Avengers'),
      ('https://lumiere-a.akamaihd.net/v1/images/p_lionking2019_19752_87709861.jpeg', 'The Lion King'),
      ('https://lumiere-a.akamaihd.net/v1/images/p_moana_19752_f3c1e45f.jpeg', 'Moana'),
      ('https://lumiere-a.akamaihd.net/v1/images/p_coco_19736_fd5fa537.jpeg', 'Coco'),
      ('https://lumiere-a.akamaihd.net/v1/images/p_starwarstheforceawakens_19719_cd20ddc5.jpeg', 'Star Wars: The Force Awakens'),
      ('https://lumiere-a.akamaihd.net/v1/images/p_incredibles2_19751_3c70013b.jpeg', 'The Incredibles 2'),
      ('https://lumiere-a.akamaihd.net/v1/images/p_disneypixarsoul_2020_21995_6e3b3c6a.jpeg', 'Soul'),
      ('https://lumiere-a.akamaihd.net/v1/images/p_ratatouille_19736_f23faa4d.jpeg', 'Ratatouille'),
      ('https://lumiere-a.akamaihd.net/v1/images/p_findingdory_19752_b5e82e0f.jpeg', 'Finding Dory'),
      ('https://lumiere-a.akamaihd.net/v1/images/p_bigherosix_19753_a868e5dd.jpeg', 'Big Hero 6'),
      ('https://lumiere-a.akamaihd.net/v1/images/p_zootopia_19752_e5f01ab7.jpeg', 'Zootopia'),
      ('https://lumiere-a.akamaihd.net/v1/images/p_ironman_19752_2fdf0a64.jpeg', 'Iron Man'),
      ('https://lumiere-a.akamaihd.net/v1/images/p_thor_19752_a87d5c25.jpeg', 'Thor'),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1400),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Text(
                'Títulos Populares',
                style: GoogleFonts.dmSans(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
            ),
            const SizedBox(height: 20),
            LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                final crossAxisCount = (width ~/ 180).clamp(2, 8);
                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: posters.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    childAspectRatio: 2 / 3,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemBuilder: (_, i) => _PosterCard(
                    imageUrl: posters[i].$1,
                    title: posters[i].$2,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _PosterCard extends StatefulWidget {
  final String imageUrl;
  final String title;
  const _PosterCard({required this.imageUrl, required this.title});

  @override
  State<_PosterCard> createState() => _PosterCardState();
}

class _PosterCardState extends State<_PosterCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        transform: Matrix4.identity()
          ..translate(0.0, _isHovered ? -12.0 : 0.0)
          ..scale(_isHovered ? 1.05 : 1.0),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(_isHovered ? 0.7 : 0.5),
                blurRadius: _isHovered ? 20 : 12,
                offset: Offset(0, _isHovered ? 12 : 6),
              ),
            ],
            border: Border.all(
              color: Colors.white.withOpacity(_isHovered ? 0.3 : 0.0),
              width: 2,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  widget.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: const Color(0xFF1A2332),
                    child: const Center(
                      child: Icon(Icons.movie, size: 48, color: Colors.white30),
                    ),
                  ),
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.center,
                        colors: [
                          Colors.black.withOpacity(0.8),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 12,
                  right: 12,
                  bottom: 12,
                  child: Text(
                    widget.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.dmSans(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      height: 1.2,
                      shadows: [
                        Shadow(
                          color: Colors.black.withOpacity(0.8),
                          offset: const Offset(0, 1),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                  ),
                ),
                if (_isHovered)
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withOpacity(0.3),
                            Colors.transparent,
                          ],
                        ),
                      ),
                      child: Center(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.3),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: const Icon(
                            Icons.play_arrow,
                            color: Colors.white,
                            size: 32,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FeatureRows extends StatelessWidget {
  const _FeatureRows();

  @override
  Widget build(BuildContext context) {
    final features = [
      (
        'Descargas Sin Límite',
        'Lleva tus películas y series favoritas contigo. Disfruta sin conexión donde quieras, cuando quieras.',
        'https://images.unsplash.com/photo-1611162617474-5b21e879e113?q=80&w=1400&auto=format&fit=crop'
      ),
      (
        'Contenido para Toda la Familia',
        'Perfiles personalizados para niños con control parental. Contenido seguro y apropiado para cada edad.',
        'https://images.unsplash.com/photo-1598899134739-24c46f58b8c0?q=80&w=1400&auto=format&fit=crop'
      ),
      (
        'Calidad Premium en Todos tus Dispositivos',
        'Transmite en hasta 4 pantallas simultáneamente. Calidad 4K UHD y Dolby Atmos disponible.',
        'https://images.unsplash.com/photo-1593359677879-a4bb92f829d1?q=80&w=1400&auto=format&fit=crop'
      ),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Column(
        children: features
            .map((f) => _FeatureRow(title: f.$1, desc: f.$2, imageUrl: f.$3))
            .toList(),
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final String title;
  final String desc;
  final String imageUrl;
  const _FeatureRow({
    required this.title,
    required this.desc,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1400),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              AspectRatio(
                aspectRatio: 16 / 7,
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: const Color(0xFF1A2332),
                  ),
                ),
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withOpacity(0.85),
                        Colors.black.withOpacity(0.3),
                      ],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                  ),
                ),
              ),
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.all(48),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 600),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: GoogleFonts.dmSans(
                              fontSize: 32,
                              fontWeight: FontWeight.w900,
                              height: 1.2,
                              letterSpacing: -0.5,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            desc,
                            style: GoogleFonts.dmSans(
                              fontSize: 18,
                              color: Colors.white.withOpacity(0.9),
                              height: 1.5,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 24),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.black,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 32,
                                vertical: 16,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                            child: Text(
                              'Descubre más',
                              style: GoogleFonts.dmSans(
                                fontWeight: FontWeight.w800,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 48),
      padding: const EdgeInsets.all(48),
      decoration: BoxDecoration(
        color: const Color(0xFF0A0E14).withOpacity(0.8),
        border: Border(
          top: BorderSide(color: Colors.white.withOpacity(0.1), width: 1),
        ),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1400),
        child: Column(
          children: [
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 24,
              runSpacing: 12,
              children: [
                _FooterLink(text: 'Términos de Uso'),
                _FooterLink(text: 'Política de Privacidad'),
                _FooterLink(text: 'Centro de Ayuda'),
                _FooterLink(text: 'Dispositivos Compatibles'),
                _FooterLink(text: 'Acerca de Disney+'),
              ],
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _SocialIcon(icon: Icons.facebook),
                const SizedBox(width: 20),
                _SocialIcon(icon: Icons.tv),
                const SizedBox(width: 20),
                _SocialIcon(icon: Icons.discord),
              ],
            ),
            const SizedBox(height: 32),
            Divider(color: Colors.white.withOpacity(0.15)),
            const SizedBox(height: 24),
            Text(
              '© ${DateTime.now().year} Demo UI inspirada en Disney+',
              textAlign: TextAlign.center,
              style: GoogleFonts.dmSans(
                fontSize: 13,
                color: Colors.white.withOpacity(0.6),
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Este proyecto no está afiliado ni respaldado por The Walt Disney Company.',
              textAlign: TextAlign.center,
              style: GoogleFonts.dmSans(
                fontSize: 12,
                color: Colors.white.withOpacity(0.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FooterLink extends StatefulWidget {
  final String text;
  const _FooterLink({required this.text});

  @override
  State<_FooterLink> createState() => _FooterLinkState();
}

class _FooterLinkState extends State<_FooterLink> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: TextButton(
        onPressed: () {},
        style: ButtonStyle(
          foregroundColor: WidgetStateProperty.all(
            _isHovered ? Colors.white : Colors.white.withOpacity(0.7),
          ),
          overlayColor: WidgetStateProperty.all(Colors.transparent),
        ),
        child: Text(
          widget.text,
          style: GoogleFonts.dmSans(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}

class _SocialIcon extends StatefulWidget {
  final IconData icon;
  const _SocialIcon({required this.icon});

  @override
  State<_SocialIcon> createState() => _SocialIconState();
}

class _SocialIconState extends State<_SocialIcon> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        child: IconButton(
          onPressed: () {},
          icon: Icon(widget.icon),
          color: _isHovered ? Colors.white : Colors.white.withOpacity(0.6),
          iconSize: 28,
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(
              _isHovered
                  ? Colors.white.withOpacity(0.1)
                  : Colors.transparent,
            ),
          ),
        ),
      ),
    );
  }
}