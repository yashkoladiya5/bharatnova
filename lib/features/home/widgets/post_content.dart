import 'package:flutter/material.dart';
import '../../../core/constants/constants.dart';

class PostContent extends StatelessWidget {
  final String text;
  final bool isExpanded;
  final VoidCallback? onExpandToggle;

  const PostContent({
    super.key,
    required this.text,
    required this.isExpanded,
    this.onExpandToggle,
  });

  @override
  Widget build(BuildContext context) {
    if (text.startsWith('Hyderabad:')) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: onExpandToggle,
            child: RichText(
              text: TextSpan(
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  height: 1.4,
                  fontSize: 14.5,
                ),
                children: [
                  const TextSpan(text: 'Hyderabad: Telangana Chief Minister, '),
                  const TextSpan(
                    text: 'A. Revanth Reddy',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const TextSpan(
                    text: ', on Thursday said that delimitation is going to be a limitation for the South.',
                  ),
                  const TextSpan(
                    text: '\n\nHe also alleged that the ',
                  ),
                  const TextSpan(
                    text: 'Centre',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const TextSpan(
                    text: ' was conspiring against ',
                  ),
                  const TextSpan(
                    text: 'South Indian states',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const TextSpan(
                    text: ' in the name of delimitation.\n\nHe said the Congress party has in principle decided to attend the meeting of political parties called by Tamil Nadu Chief Minister and DMK leader ',
                  ),
                  const TextSpan(
                    text: 'MK Stalin',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const TextSpan(
                    text: ' in Chennai on ',
                  ),
                  const TextSpan(
                    text: 'March 22',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const TextSpan(
                    text: ' to discuss the impact of the proposed delimitation on the ',
                  ),
                  const TextSpan(
                    text: 'Southern states',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const TextSpan(
                    text: '.\n\nRevanth Reddy, who is one of the seven chief ministers invited by ',
                  ),
                  const TextSpan(
                    text: 'CM Stalin',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const TextSpan(
                    text: ' for the meeting, said he would attend the meeting after taking permission from the ',
                  ),
                  const TextSpan(
                    text: 'Congress',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const TextSpan(
                    text: ' high comm...',
                  ),
                  TextSpan(
                    text: isExpanded ? 'ission.' : ' Read More',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isExpanded ? AppColors.textPrimary : AppColors.verifiedBadge,
                      decoration: isExpanded ? TextDecoration.none : TextDecoration.underline,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    }

    final bool canExpand = text.length > 200;
    final String displayText = (canExpand && !isExpanded)
        ? '${text.substring(0, 180)}...'
        : text;

    return GestureDetector(
      onTap: onExpandToggle,
      child: RichText(
        text: TextSpan(
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            height: 1.4,
            fontSize: 14.5,
            color: AppColors.textPrimary,
          ),
          children: [
            TextSpan(text: displayText),
            if (canExpand)
              TextSpan(
                text: isExpanded ? ' Show Less' : ' Read More',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.verifiedBadge,
                  decoration: TextDecoration.underline,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
