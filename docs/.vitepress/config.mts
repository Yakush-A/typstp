import { defineConfig } from 'vitepress'

export default defineConfig({
    lang: 'ru-RU',
    title: 'typstp',
    description: 'Неофициальный шаблон Typst для БГУИР СТП 01-2024',
    base: '/typstp/',

    markdown: {
        math: true,
    },

    themeConfig: {
        nav: [
            { text: 'Начало работы', link: '/getting-started'},
            { text: 'Использование', link: '/guide'},
            { text: 'Справка', link: '/reference'},
        ],

        sidebar: [
            {
                text: 'Начало работы',
                items: [
                    {
                        text: 'Быстрый старт',
                        link: '/getting-started/quick-start'
                    }, {
                        text: 'Typst Universe',
                        link: '/getting-started/universe'
                    }, {
                        text: 'Установка',
                        link: '/getting-started/installing' 
                    }, { 
                        text: 'Скилл', 
                        link: '/getting-started/skill' 
                    }, { 
                        text: 'Также рекомендую', 
                        link: '/getting-started/honorable-mention' 
                    },
                ]
            },
            {
                text: 'Использование',
                items: [
                    {
                        text: 'Настройки шаблона',
                        link: '/guide/template'
                    },
                    {
                        text: 'Текст, списки, перечисления',
                        link: '/guide/text'
                    },
                    {
                        text: 'Иллюстрации',
                        link: '/guide/images' 
                    },
                    { 
                        text: 'Таблицы', 
                        link: '/guide/tables' 
                    },
                    { 
                        text: 'Ссылки, сноски', 
                        link: '/guide/refs' 
                    },
                    { 
                        text: 'Список использованных источников', 
                        link: '/guide/bibliography' 
                    },
                    { 
                        text: 'Приложения', 
                        link: '/guide/appendices' 
                    },
                    { 
                        text: 'Стандартные страницы', 
                        link: '/guide/pages' 
                    },
                    { 
                        text: 'Перечень элементов', 
                        link: '/guide/list-of-elements' 
                    },
                    { 
                        text: 'Ведомость документов', 
                        link: '/guide/list-of-documents' 
                    },
                ]
            },
            {
                text: 'Справка',
                items: [
                    {
                        text: 'API',
                        link: '/reference/api'
                    }, {
                        text: 'Покрытие СТП',
                        link: '/reference/stp'
                    }, {
                        text: 'Ограничения',
                        link: '/reference/limitations' 
                    }, { 
                        text: 'Журнал изменений', 
                        link: '/reference/changelog' 
                    },
                ]
            },
        ],


        search: {
            provider: 'local',
        },

        socialLinks: [
            { icon: 'github', link: 'https://github.com/Yakush-A/typstp' },
            { icon: 'telegram', link: 'https://t.me/PG_YI' },
        ],


        footer: {
            message: 'MIT License',
            copyright: '© 2026 Alexey Yakush',
        },
    }

})

