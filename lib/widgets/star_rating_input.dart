import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

class StarRatingInput extends StatefulWidget {
  final int initialRating;
  final ValueChanged<int>? onRatingChanged;

  const StarRatingInput({
    super.key,
    this.initialRating = 0,
    this.onRatingChanged,
  });

  @override
  State<StarRatingInput> createState() => _StarRatingInputState();
}

class _StarRatingInputState extends State<StarRatingInput> {
  late int _rating;

  @override
  void initState() {
    super.initState();
    _rating = widget.initialRating;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (index) {
        final starIndex = index + 1;
        return GestureDetector(
          onTap: () {
            setState(() {
              _rating = starIndex;
            });
            if (widget.onRatingChanged != null) {
              widget.onRatingChanged!(_rating);
            }
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Icon(
              starIndex <= _rating ? Icons.star : Icons.star_border,
              color: starIndex <= _rating 
                    ? AppColors.primary 
                    : AppColors.textSecondary.withValues(alpha: 0.5),
              size: 40,
            ),
          ),
        );
      }),
    );
  }
}
