import 'package:flutter/material.dart';
import 'package:mindcare_chatbot/models/motivational_card_model.dart';

final List<MotivationalCardModel> localFallbackQuotes = [
  // ─── Motivation ───────────────────────────────────────────
  MotivationalCardModel(
    id: 'local_1',
    title: '"The only way to do great work is to love what you do."',
    description: '— Steve Jobs',
    tag: 'Motivation',
    gradientColors: [Color(0xFF51A4E1), Color(0xFFBAEED7)],
  ),
  MotivationalCardModel(
    id: 'local_2',
    title:
        '"Success is not final, failure is not fatal: it is the courage to continue that counts."',
    description: '— Winston Churchill',
    tag: 'Motivation',
    gradientColors: [Color(0xFFB195F5), Color(0xFF5599E3)],
  ),
  MotivationalCardModel(
    id: 'local_3',
    title: '"It does not matter how slowly you go as long as you do not stop."',
    description: '— Confucius',
    tag: 'Motivation',
    gradientColors: [Color(0xFFF7AA5A), Color(0xFFFB897B)],
  ),
  MotivationalCardModel(
    id: 'local_4',
    title: '"Believe you can and you are halfway there."',
    description: '— Theodore Roosevelt',
    tag: 'Motivation',
    gradientColors: [Color(0xFF70D696), Color(0xFFBBF2CD)],
  ),
  MotivationalCardModel(
    id: 'local_5',
    title: '"Start where you are. Use what you have. Do what you can."',
    description: '— Arthur Ashe',
    tag: 'Motivation',
    gradientColors: [Color(0xFFFF7E5F), Color(0xFFFEB47B)],
  ),

  // ─── Self-Care ─────────────────────────────────────────────
  MotivationalCardModel(
    id: 'local_6',
    title:
        '"Your mental health is a priority. Your happiness is essential. Your self-care is a necessity."',
    description: '— Mental Health Advocate',
    tag: 'Self-Care',
    gradientColors: [Color(0xFF70D696), Color(0xFFBBF2CD)],
  ),
  MotivationalCardModel(
    id: 'local_7',
    title:
        '"Almost everything will work again if you unplug it for a few minutes, including you."',
    description: '— Anne Lamott',
    tag: 'Self-Care',
    gradientColors: [Color(0xFFA8E063), Color(0xFF56AB2F)],
  ),
  MotivationalCardModel(
    id: 'local_8',
    title:
        '"Rest when you are weary. Refresh and renew yourself, your body, your mind, your spirit."',
    description: '— Ralph Marston',
    tag: 'Self-Care',
    gradientColors: [Color(0xFFE0EAFC), Color(0xFFCFDEF3)],
  ),
  MotivationalCardModel(
    id: 'local_9',
    title:
        '"Nourishing yourself in a way that helps you blossom in the direction you want to go is attainable."',
    description: '— Deborah Day',
    tag: 'Self-Care',
    gradientColors: [Color(0xFFFBC2EB), Color(0xFFA6C1EE)],
  ),

  // ─── Positivity ────────────────────────────────────────────
  MotivationalCardModel(
    id: 'local_10',
    title:
        '"Keep your face always toward the sunshine and shadows will fall behind you."',
    description: '— Walt Whitman',
    tag: 'Positivity',
    gradientColors: [Color(0xFFFFD93D), Color(0xFFF9A826)],
  ),
  MotivationalCardModel(
    id: 'local_11',
    title:
        '"Positive thinking will let you do everything better than negative thinking will."',
    description: '— Zig Ziglar',
    tag: 'Positivity',
    gradientColors: [Color(0xFFFAD961), Color(0xFFF76B1C)],
  ),
  MotivationalCardModel(
    id: 'local_12',
    title:
        '"Once you replace negative thoughts with positive ones, you will start having positive results."',
    description: '— Willie Nelson',
    tag: 'Positivity',
    gradientColors: [Color(0xFFA8E063), Color(0xFF56AB2F)],
  ),
  MotivationalCardModel(
    id: 'local_13',
    title:
        '"Wherever you go, no matter what the weather, always bring your own sunshine."',
    description: '— Anthony J. D\'Angelo',
    tag: 'Positivity',
    gradientColors: [Color(0xFFF2994A), Color(0xFFF2C94C)],
  ),

  // ─── Strength ──────────────────────────────────────────────
  MotivationalCardModel(
    id: 'local_14',
    title:
        '"Strength does not come from what you can do. It comes from overcoming the things you once thought you could not."',
    description: '— Rikki Rogers',
    tag: 'Strength',
    gradientColors: [Color(0xFFFF7E5F), Color(0xFFFEB47B)],
  ),
  MotivationalCardModel(
    id: 'local_15',
    title:
        '"You never know how strong you are until being strong is your only choice."',
    description: '— Bob Marley',
    tag: 'Strength',
    gradientColors: [Color(0xFF4A00E0), Color(0xFF8E2DE2)],
  ),
  MotivationalCardModel(
    id: 'local_16',
    title: '"Courage is not the absence of fear, but the triumph over it."',
    description: '— Nelson Mandela',
    tag: 'Strength',
    gradientColors: [Color(0xFFFC5C7D), Color(0xFF6A82FB)],
  ),
  MotivationalCardModel(
    id: 'local_17',
    title:
        '"The human capacity for burden is like bamboo — far more flexible than you ever believe at first glance."',
    description: '— Jodi Picoult',
    tag: 'Strength',
    gradientColors: [Color(0xFF00B4DB), Color(0xFF0083B0)],
  ),

  // ─── Healing ───────────────────────────────────────────────
  MotivationalCardModel(
    id: 'local_18',
    title: '"Healing takes time, and asking for help is a courageous step."',
    description: '— Mariska Hargitay',
    tag: 'Healing',
    gradientColors: [Color(0xFFA8E6CF), Color(0xFFD4EDDA)],
  ),
  MotivationalCardModel(
    id: 'local_19',
    title: '"The wound is the place where the Light enters you."',
    description: '— Rumi',
    tag: 'Healing',
    gradientColors: [Color(0xFFB993D6), Color(0xFF8CA6DB)],
  ),
  MotivationalCardModel(
    id: 'local_20',
    title:
        '"Healing is not linear. It is okay to have bad days. Progress is still progress."',
    description: '— Unknown',
    tag: 'Healing',
    gradientColors: [Color(0xFFE0EAFC), Color(0xFFCFDEF3)],
  ),
  MotivationalCardModel(
    id: 'local_21',
    title:
        '"You don\'t have to see the whole staircase, just take the first step."',
    description: '— Martin Luther King Jr.',
    tag: 'Healing',
    gradientColors: [Color(0xFFD4FC79), Color(0xFF96E6A1)],
  ),

  // ─── Hope ──────────────────────────────────────────────────
  MotivationalCardModel(
    id: 'local_22',
    title:
        '"Hope is being able to see that there is light despite all of the darkness."',
    description: '— Desmond Tutu',
    tag: 'Hope',
    gradientColors: [Color(0xFFFDC830), Color(0xFFF37335)],
  ),
  MotivationalCardModel(
    id: 'local_23',
    title:
        '"Everything will be okay in the end. If it\'s not okay, it\'s not the end."',
    description: '— John Lennon',
    tag: 'Hope',
    gradientColors: [Color(0xFF00B4DB), Color(0xFF0083B0)],
  ),
  MotivationalCardModel(
    id: 'local_24',
    title: '"Hope is a waking dream."',
    description: '— Aristotle',
    tag: 'Hope',
    gradientColors: [Color(0xFFFC5C7D), Color(0xFF6A82FB)],
  ),
  MotivationalCardModel(
    id: 'local_25',
    title: '"When the world says give up, hope whispers try it one more time."',
    description: '— Unknown',
    tag: 'Hope',
    gradientColors: [Color(0xFF4A00E0), Color(0xFF8E2DE2)],
  ),
];
