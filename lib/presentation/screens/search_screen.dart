import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:samuelon/presentation/cubits/blocs.dart';

class SearchScreen extends StatelessWidget {
  static String name = 'search';
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController();

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: TextField(
          controller: controller,
          onChanged: (value) {
            context.read<CityCubit>().updateCityName(value);
            context.read<CityCubit>().getCities(value);
          },
          decoration: InputDecoration(suffixIcon: Icon(Icons.search)),
        ),
        actions: [SizedBox(width: 60)],
      ),
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 32, vertical: 36),
          height: 600,
          child: BlocBuilder<CityCubit, CityState>(
            builder: (context, state) {
              final citiesList = state.cities;
                    
              return citiesList.isEmpty
                  ? Text('No se encontró la ciudad')
                  : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12),
                    child: ListView.builder(
                      itemCount: citiesList.length,
                      itemBuilder: (context, index) {
                        final city = citiesList[index];
                      
                        return ListTile(
                          onTap: () async {
                            FocusScope.of(context).unfocus();
                            await Future.delayed(const Duration(milliseconds: 200));
                            if (!context.mounted) return;
                            context.read<MyCitiesCubit>().saveCity(city);
                            context.pop();
                          },
                          title: Text(city.name),
                          subtitle: Text('País: ${city.country}\nEstado: ${city.state}'),
                          trailing: const Icon(Icons.add_circle_outline_rounded, color: Colors.blueAccent),
                        );
                    },),
                  );
            },
          ),
        ),
      ),
    );
  }
}
