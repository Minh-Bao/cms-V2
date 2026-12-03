// tailwind.config.js
const plugin = require('tailwindcss/plugin')

const colors = require('tailwindcss/colors')

const defaultTheme = require('tailwindcss/defaultTheme')

module.exports = {
    content: [
        './storage/framework/views/*.php',
        './resources/**/*.blade.php',
        './resources/**/*.js',
        './resources/**/*.vue',
    ],
    darkMode: 'media',
    theme: {
        
        extend: {
            fontFamily: {
                sans: ['Inter var', ...defaultTheme.fontFamily.sans],
                frontsite: ['Avenir'],
            },
            colors: {
                mainText: ['#5a5a5a;'],
                pinkNC: ['#ce4963;'],
                pink: {
                    450: '#ce4963'
                  },
                white:{
                    450: '#f2f2f2'
                },
                cyan: colors.cyan,
            },
        },
    },
    variants: {
        extend: {},
    },
    plugins: [
        plugin(({ addUtilities }) => {
            addUtilities({
                '.text-shadow-lg': {
                    textShadow: '3px 3px 6px rgba(0, 0, 0, 0.26), 0 0 5px rgba(15, 3, 86, 0.22)',
                },
            })
        }),
        require('@tailwindcss/forms'),
    ],
    important: true,
  }
  