/** @type {import('tailwindcss').Config} */
module.exports = {
	darkMode: ['class'],
	content: [
		'./pages/**/*.{ts,tsx}',
		'./components/**/*.{ts,tsx}',
		'./app/**/*.{ts,tsx}',
		'./src/**/*.{ts,tsx}',
	],
	theme: {
		container: {
			center: true,
			padding: '2rem',
			screens: {
				'2xl': '1400px',
			},
		},
		extend: {
			colors: {
				// Editorial Design System Colors
				text: {
					primary: '#1A1A1A',
					secondary: '#4A4A4A',
					tertiary: '#6B6B6B',
				},
				bg: {
					primary: '#FEFEFE',
					surface: '#F9F9F7',
					divider: '#E5E5E0',
				},
				accent: {
					primary: '#1A3A52', // VW Blue
					hover: '#0F2635',
					secondary: '#D97628', // Vintage Orange
				},
			},
			fontFamily: {
				headline: ['Playfair Display', 'Georgia', 'serif'],
				body: ['Georgia', 'Charter', 'Bitstream Charter', 'serif'],
				ui: ['Inter', '-apple-system', 'sans-serif'],
			},
			fontSize: {
				display: ['64px', { lineHeight: '1.1', letterSpacing: '-0.01em' }],
				headline: ['48px', { lineHeight: '1.2' }],
				subhead: ['28px', { lineHeight: '1.3' }],
				'body-lg': ['21px', { lineHeight: '1.7' }],
				body: ['18px', { lineHeight: '1.6' }],
				small: ['16px', { lineHeight: '1.6' }],
				meta: ['14px', { lineHeight: '1.5', letterSpacing: '0.01em' }],
			},
			spacing: {
				xs: '8px',
				sm: '16px',
				md: '24px',
				lg: '32px',
				xl: '40px',
				'2xl': '64px',
				'3xl': '96px',
			},
			borderRadius: {
				none: '0px',
				sm: '4px',
				md: '8px',
			},
			boxShadow: {
				sm: '0 2px 8px rgba(0,0,0,0.06)',
				md: '0 4px 12px rgba(0,0,0,0.08)',
				lg: '0 8px 24px rgba(0,0,0,0.12)',
			},
			maxWidth: {
				article: '750px',
				content: '1280px',
			},
			transitionDuration: {
				fast: '200ms',
				standard: '300ms',
				slow: '400ms',
			},
		},
	},
	plugins: [require('tailwindcss-animate')],
}
