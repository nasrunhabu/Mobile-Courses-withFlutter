//import 'package:flutter/material.dart';
import 'package:material_ui/material_ui.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
        appBar: AppBar(
          title: Text('Profil'),
          centerTitle: true,
          actions: [
            IconButton(
              tooltip: 'Pengaturan',
              onPressed: () {},
              icon: Icon(Icons.settings_outlined),
            ),
          ],
        ),
        body: ListView(
          padding: EdgeInsets.all(20),
          children: [
            SizedBox(height: 8),
            Center(
              child: CircleAvatar(
                radius: 48,
                backgroundColor: colorScheme.primaryContainer,
        // Gunakan URL gambar langsung (bukan link halaman Facebook)
                backgroundImage: const NetworkImage(
                'https://contoh-domain.com/foto-profil.jpg',
                ),
              ),
            ),
            SizedBox(height: 16),
            Text(
              'John Doe',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            SizedBox(height: 4),
            Text(
              'john.doe@email.com',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
            ),
            SizedBox(height: 20),
            Center(
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.edit_outlined),
                label: Text('Edit profil'),
              ),
            ),
            SizedBox(height: 28),
            Text(
              'Akun',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            SizedBox(height: 8),
            Card(
              margin: EdgeInsets.zero,
              child: Column(
                children: [
                  _ProfileMenuTile(
                    icon: Icons.person_outline,
                    title: 'Informasi pribadi',
                    subtitle: 'Nama, email, dan nomor telepon',
                    onTap: () {},
                  ),
                  Divider(height: 1, indent: 56),
                  _ProfileMenuTile(
                    icon: Icons.location_on_outlined,
                    title: 'Alamat tersimpan',
                    subtitle: 'Kelola alamat Anda',
                    onTap: () {},
                  ),
                  Divider(height: 1, indent: 56),
                  _ProfileMenuTile(
                    icon: Icons.notifications_none,
                    title: 'Notifikasi',
                    subtitle: 'Atur pemberitahuan aplikasi',
                    onTap: () {},
                  ),
                  Divider(height: 1, indent: 56),
                  _ProfileMenuTile(
                    icon: Icons.help_outline,
                    title: 'Pusat bantuan',
                    subtitle: 'Bantuan dan pertanyaan umum',
                    onTap: () {},
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            OutlinedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.logout),
              label: Text('Keluar'),
              style: OutlinedButton.styleFrom(
                foregroundColor: colorScheme.error,
                side: BorderSide(color: colorScheme.error),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ],
        ),
    );
  }
}


class _ProfileMenuTile extends StatelessWidget {
  const _ProfileMenuTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
