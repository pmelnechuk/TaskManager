import 'package:flutter/material.dart';

class Background extends StatelessWidget {
  const Background({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(
              'https://lh3.googleusercontent.com/aida-public/AB6AXuBxZsYFZOGUEqbBZgpmJRijc2WNKxD7q_FWlxodChCaaVGFXVbotGseI5TqYYGix7NeP0B84CCK0UOWuph7yrbYQesHEER8zb9tWH8-aMKNWI-yUT_xkgTYFWXXuT5hEmk3U66M56J-1yanxYw2pUrhjtqLbfrmAxcHntUGbpm8yaeWGI6fRnT5CIzkf6KCOeKsLXduZtK4rSN0h5FWH-fs7kEeojBjYJ0tfXzDHRAcQolSXB2cbENGTo5v-HRMDkmDsRNSt0DsyA2_'),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF3B325B).withOpacity(0.4),
              const Color(0xFF2A2A38).withOpacity(0.7),
            ],
          ),
        ),
      ),
    );
  }
}
