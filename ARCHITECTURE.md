lib/

├── main.dart

├── app/

│   ├── app.dart                    # MaterialApp + theme + router

│   ├── router/

│   │   ├── app_router.dart

│   │   ├── route_names.dart

│   │   └── route_guards.dart

│   └── theme/

│       ├── app_theme.dart

│       ├── app_colors.dart

│       └── app_typography.dart

│

├── core/

│   ├── calculator/                 # Shared math engine

│   │   ├── expression_parser.dart

│   │   ├── scientific_functions.dart

│   │   ├── angle_mode.dart

│   │   └── calculator_result.dart

│   ├── constants/

│   │   ├── app_constants.dart

│   │   └── unit_constants.dart

│   ├── errors/

│   │   ├── app_exception.dart

│   │   └── failure.dart

│   ├── extensions/

│   │   ├── string_extensions.dart

│   │   └── num_extensions.dart

│   ├── utils/

│   │   ├── formatters.dart

│   │   ├── validators.dart

│   │   └── debouncer.dart

│   └── widgets/

│       ├── calc_button.dart

│       ├── calc_display.dart

│       ├── app_scaffold.dart

│       ├── loading_indicator.dart

│       └── error_view.dart

│

├── data/

│   ├── datasources/

│   │   ├── local/

│   │   │   ├── hive_storage.dart

│   │   │   ├── history_local_ds.dart

│   │   │   ├── settings_local_ds.dart

│   │   │   └── formula_local_ds.dart

│   │   └── remote/

│   │       ├── currency_api_ds.dart

│   │       └── exchange_rate_cache.dart

│   ├── models/                     # DTOs (JSON/Hive adapters)

│   │   ├── history_entry_dto.dart

│   │   ├── settings_dto.dart

│   │   ├── formula_dto.dart

│   │   └── exchange_rate_dto.dart

│   └── repositories/

│       ├── history_repository_impl.dart

│       ├── settings_repository_impl.dart

│       ├── currency_repository_impl.dart

│       └── formula_repository_impl.dart

│

├── domain/

│   ├── entities/

│   │   ├── history_entry.dart

│   │   ├── calculator_state.dart

│   │   ├── unit_conversion.dart

│   │   ├── currency_rate.dart

│   │   ├── formula.dart

│   │   ├── graph_function.dart

│   │   └── app_settings.dart

│   ├── repositories/               # Abstract contracts

│   │   ├── history_repository.dart

│   │   ├── settings_repository.dart

│   │   ├── currency_repository.dart

│   │   └── formula_repository.dart

│   └── usecases/

│       ├── evaluate_expression.dart

│       ├── save_history_entry.dart

│       ├── convert_unit.dart

│       ├── convert_currency.dart

│       └── search_formulas.dart

│

├── features/

│   ├── dashboard/

│   │   ├── presentation/

│   │   │   ├── screens/

│   │   │   │   └── dashboard_screen.dart

│   │   │   ├── widgets/

│   │   │   │   ├── module_card.dart

│   │   │   │   ├── quick_calc_bar.dart

│   │   │   │   └── recent_history_strip.dart

│   │   │   └── providers/

│   │   │       └── dashboard_provider.dart

│   │   └── domain/

│   │       └── entities/

│   │           └── dashboard_module.dart

│   │

│   ├── standard_calculator/

│   │   └── presentation/

│   │       ├── screens/

│   │       │   └── standard_calculator_screen.dart

│   │       ├── widgets/

│   │       │   ├── numpad.dart

│   │       │   └── standard_display.dart

│   │       └── providers/

│   │           └── standard_calc_provider.dart

│   │

│   ├── scientific_calculator/

│   │   └── presentation/

│   │       ├── screens/

│   │       │   └── scientific_calculator_screen.dart

│   │       ├── widgets/

│   │       │   ├── scientific_keypad.dart

│   │       │   └── function_panel.dart

│   │       └── providers/

│   │           └── scientific_calc_provider.dart

│   │

│   ├── unit_converter/

│   │   ├── data/

│   │   │   └── unit_definitions.dart

│   │   └── presentation/

│   │       ├── screens/

│   │       │   ├── unit_converter_screen.dart

│   │       │   └── unit_category_screen.dart

│   │       ├── widgets/

│   │       │   ├── unit_picker.dart

│   │       │   └── conversion_result_card.dart

│   │       └── providers/

│   │           └── unit_converter_provider.dart

│   │

│   ├── currency_converter/

│   │   └── presentation/

│   │       ├── screens/

│   │       │   └── currency_converter_screen.dart

│   │       ├── widgets/

│   │       │   ├── currency_picker.dart

│   │       │   └── rate_info_banner.dart

│   │       └── providers/

│   │           └── currency_converter_provider.dart

│   │

│   ├── student_toolkit/

│   │   ├── data/

│   │   │   └── student_tools_registry.dart

│   │   └── presentation/

│   │       ├── screens/

│   │       │   ├── student_toolkit_screen.dart

│   │       │   ├── gpa_calculator_screen.dart

│   │       │   ├── percentage_calculator_screen.dart

│   │       │   └── quadratic_solver_screen.dart

│   │       └── providers/

│   │           └── student_tool_provider.dart

│   │

│   ├── engineering_toolkit/

│   │   ├── data/

│   │   │   └── engineering_tools_registry.dart

│   │   └── presentation/

│   │       ├── screens/

│   │       │   ├── engineering_toolkit_screen.dart

│   │       │   ├── ohm_law_screen.dart

│   │       │   ├── beam_load_screen.dart

│   │       │   └── resistor_color_code_screen.dart

│   │       └── providers/

│   │           └── engineering_tool_provider.dart

│   │

│   ├── formula_library/

│   │   └── presentation/

│   │       ├── screens/

│   │       │   ├── formula_library_screen.dart

│   │       │   ├── formula_category_screen.dart

│   │       │   └── formula_detail_screen.dart

│   │       ├── widgets/

│   │       │   ├── formula_card.dart

│   │       │   └── formula_search_bar.dart

│   │       └── providers/

│   │           └── formula_library_provider.dart

│   │

│   ├── voice_calculator/

│   │   └── presentation/

│   │       ├── screens/

│   │       │   └── voice_calculator_screen.dart

│   │       ├── widgets/

│   │       │   ├── voice_waveform.dart

│   │       │   └── transcript_display.dart

│   │       └── providers/

│   │           └── voice_calc_provider.dart

│   │

│   ├── graph_plotter/

│   │   └── presentation/

│   │       ├── screens/

│   │       │   └── graph_plotter_screen.dart

│   │       ├── widgets/

│   │       │   ├── function_input_field.dart

│   │       │   ├── graph_canvas.dart

│   │       │   └── axis_controls.dart

│   │       └── providers/

│   │           └── graph_plotter_provider.dart

│   │

│   ├── history/

│   │   └── presentation/

│   │       ├── screens/

│   │       │   ├── history_screen.dart

│   │       │   └── history_detail_screen.dart

│   │       ├── widgets/

│   │       │   ├── history_list_tile.dart

│   │       │   └── history_filter_chips.dart

│   │       └── providers/

│   │           └── history_provider.dart

│   │

│   └── settings/

│       └── presentation/

│           ├── screens/

│           │   ├── settings_screen.dart

│           │   ├── appearance_settings_screen.dart

│           │   ├── calculator_settings_screen.dart

│           │   └── about_screen.dart

│           ├── widgets/

│           │   └── settings_tile.dart

│           └── providers/

│               └── settings_provider.dart

│

├── services/

│   ├── calculator_service.dart

│   ├── history_service.dart

│   ├── unit_conversion_service.dart

│   ├── currency_service.dart

│   ├── speech_service.dart

│   ├── graph_plotting_service.dart

│   ├── formula_service.dart

│   └── connectivity_service.dart

│

└── di/

    └── providers.dart              # Riverpod root providers / overrides

assets/

├── data/

│   ├── formulas.json

│   ├── units.json

│   └── currencies.json             # Fallback static list

└── images/

    └── module_icons/

test/

├── core/calculator/

├── features/

└── services/