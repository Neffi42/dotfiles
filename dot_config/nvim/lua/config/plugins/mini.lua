local mini_utils = require 'config.utils.mini'
require('mini.files').setup { content = { filter = mini_utils.filter_hide } }
require('mini.ai').setup { n_lines = 500 }
require('mini.surround').setup()
require('mini.trailspace').setup()
