import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../cubits/dzikir_cubit.dart';
import '../cubits/dzikir_state.dart';
import '../widgets/dzikir_button.dart';
import '../widgets/progress_ring.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DzikirCubit>().loadDzikir();
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isTablet = size.width > 600;
    final isLandscape = size.width > size.height;

    return Scaffold(
      body: Container(
        width: size.width,
        height: size.height,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF5F5DC),
              Color(0xFFFFF8E1),
              Color(0xFFFFFDE7),
            ],
          ),
        ),
        child: SafeArea(
          child: BlocBuilder<DzikirCubit, DzikirState>(
            builder: (context, state) {
              if (state.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              final cubit = context.read<DzikirCubit>();

              if (isLandscape && isTablet) {
                return _buildLandscapeLayout(context, state, cubit, size);
              } else if (isTablet) {
                return _buildTabletLayout(context, state, cubit, size);
              } else {
                return _buildMobileLayout(context, state, cubit, size);
              }
            },
          ),
        ),
      ),
    );
  }

  Widget _buildMobileLayout(
      BuildContext context, DzikirState state, DzikirCubit cubit, Size size) {
    final buttonSize = size.width * 0.5;
    final ringSize = size.width * 0.65;
    final titleFontSize = size.width * 0.08;
    final subtitleFontSize = size.width * 0.06;

    return SizedBox(
      width: size.width,
      child: Column(
        children: [
          SizedBox(height: size.height * 0.02),
          // Header
          Text(
            'Dzikir Counter',
            style: GoogleFonts.amiriQuran(
              fontSize: titleFontSize,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1B5E20),
            ),
          ),

          SizedBox(height: size.height * 0.015),

          // Dzikir name
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.06,
              vertical: size.height * 0.015,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFF1B5E20).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              state.dzikir.name,
              style: GoogleFonts.amiriQuran(
                fontSize: subtitleFontSize,
                color: const Color(0xFF1B5E20),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          SizedBox(height: size.height * 0.03),

          // Progress ring
          ProgressRing(
            progress: state.progress,
            current: state.dzikir.count,
            target: state.dzikir.target,
            size: ringSize,
          ),

          SizedBox(height: size.height * 0.03),

          // Dzikir button
          DzikirButton(
            onPressed: cubit.increment,
            count: state.dzikir.count,
            size: buttonSize,
          ),

          const Spacer(),

          // Reset button
          Padding(
            padding: EdgeInsets.only(bottom: size.height * 0.04),
            child: _buildResetButton(context, cubit, size.width * 0.04),
          ),
        ],
      ),
    );
  }

  Widget _buildTabletLayout(
      BuildContext context, DzikirState state, DzikirCubit cubit, Size size) {
    final buttonSize = size.width * 0.28;
    final ringSize = size.width * 0.38;
    final titleFontSize = size.width * 0.05;
    final subtitleFontSize = size.width * 0.035;

    return SizedBox(
      width: size.width,
      child: Column(
        children: [
          SizedBox(height: size.height * 0.03),
          // Header
          Text(
            'Dzikir Counter',
            style: GoogleFonts.amiriQuran(
              fontSize: titleFontSize,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1B5E20),
            ),
          ),

          SizedBox(height: size.height * 0.02),

          // Dzikir name
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.04,
              vertical: size.height * 0.015,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFF1B5E20).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              state.dzikir.name,
              style: GoogleFonts.amiriQuran(
                fontSize: subtitleFontSize,
                color: const Color(0xFF1B5E20),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          SizedBox(height: size.height * 0.03),

          // Progress ring and button in a row for tablet
          Expanded(
            child: SizedBox(
              width: size.width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ProgressRing(
                    progress: state.progress,
                    current: state.dzikir.count,
                    target: state.dzikir.target,
                    size: ringSize,
                  ),
                  DzikirButton(
                    onPressed: cubit.increment,
                    count: state.dzikir.count,
                    size: buttonSize,
                  ),
                ],
              ),
            ),
          ),

          // Reset button
          Padding(
            padding: EdgeInsets.only(bottom: size.height * 0.04),
            child: _buildResetButton(context, cubit, size.width * 0.025),
          ),
        ],
      ),
    );
  }

  Widget _buildLandscapeLayout(
      BuildContext context, DzikirState state, DzikirCubit cubit, Size size) {
    final buttonSize = size.height * 0.5;
    final ringSize = size.height * 0.65;
    final titleFontSize = size.height * 0.08;
    final subtitleFontSize = size.height * 0.05;

    return SizedBox(
      width: size.width,
      child: Row(
        children: [
          // Left side - title and info
          Expanded(
            flex: 2,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.03),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Dzikir Counter',
                    style: GoogleFonts.amiriQuran(
                      fontSize: titleFontSize,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1B5E20),
                    ),
                  ),
                  SizedBox(height: size.height * 0.03),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.03,
                      vertical: size.height * 0.02,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1B5E20).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      state.dzikir.name,
                      style: GoogleFonts.amiriQuran(
                        fontSize: subtitleFontSize,
                        color: const Color(0xFF1B5E20),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  SizedBox(height: size.height * 0.05),
                  _buildResetButton(context, cubit, size.height * 0.025),
                ],
              ),
            ),
          ),

          // Right side - progress and button
          Expanded(
            flex: 3,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ProgressRing(
                  progress: state.progress,
                  current: state.dzikir.count,
                  target: state.dzikir.target,
                  size: ringSize,
                ),
                DzikirButton(
                  onPressed: cubit.increment,
                  count: state.dzikir.count,
                  size: buttonSize,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResetButton(
      BuildContext context, DzikirCubit cubit, double fontSize) {
    return ElevatedButton.icon(
      onPressed: () {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Reset Dzikir'),
            content:
                const Text('Apakah Anda yakin ingin mereset hitungan dzikir?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Batal'),
              ),
              TextButton(
                onPressed: () {
                  cubit.reset();
                  Navigator.pop(context);
                },
                child: const Text('Reset'),
              ),
            ],
          ),
        );
      },
      icon: const Icon(Icons.refresh),
      label: Text(
        'Reset',
        style: GoogleFonts.poppins(fontSize: fontSize),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.red[400],
        foregroundColor: Colors.white,
        padding: EdgeInsets.symmetric(
          horizontal: fontSize * 2,
          vertical: fontSize,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
    );
  }
}
