import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/features/category/data/model/category_model.dart';
import 'package:al_attrash/features/category/presentation/cubit/manage_category/manage_category_cubit.dart';
import 'package:al_attrash/features/category/presentation/widgets/add_edit_category_header.dart';
import 'package:al_attrash/features/category/presentation/widgets/add_edit_category_submit_button.dart';
import 'package:al_attrash/features/category/presentation/widgets/category_form_fields.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddEditCategoryBody extends StatefulWidget {
  final CategoryModel? categoryModel;
  final bool isLoading;

  const AddEditCategoryBody({
    super.key,
    this.categoryModel,
    required this.isLoading,
  });

  @override
  State<AddEditCategoryBody> createState() => _AddEditCategoryBodyState();
}

class _AddEditCategoryBodyState extends State<AddEditCategoryBody> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _descController;

  bool get isEditing => widget.categoryModel != null;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: widget.categoryModel?.name ?? '',
    );
    _descController = TextEditingController(
      text: widget.categoryModel?.description ?? '',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 20.rW, vertical: 12.rH),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AddEditCategoryHeader(isEditing: isEditing),
              AppGap.h32,
              CategoryFormFields(
                nameController: _nameController,
                descController: _descController,
                isLoading: widget.isLoading,
              ),
              AppGap.h32,
              AddEditSubmitButton(
                icon: isEditing
                    ? Icons.check_circle_rounded
                    : Icons.add_circle_rounded,
                data: isEditing ? 'حفظ التغييرات' : 'تأكيد إضافة القسم',
                isLoading: widget.isLoading,
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final name = _nameController.text.trim();
      final desc = _descController.text.trim();
      final cubit = BlocProvider.of<ManageCategoryCubit>(context);

      if (isEditing) {
        cubit.updateCategory(
          categoryId: widget.categoryModel!.categoryId!,
          name: name,
          description: desc,
        );
      } else {
        cubit.addCategory(name: name, description: desc);
      }
    }
  }
}
