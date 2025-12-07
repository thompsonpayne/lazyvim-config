return {
  {
    "nvim-mini/mini.move",
    opts = {
      mappings = {
        -- On macOS, Option key sends special characters by default:
        -- Option+h = ˙, Option+j = ∆, Option+k = ˚, Option+l = ¬
        left = "˙", -- Option+h
        right = "¬", -- Option+l
        down = "∆", -- Option+j
        up = "˚", -- Option+k

        line_left = "˙", -- Option+h
        line_right = "¬", -- Option+l
        line_down = "∆", -- Option+j
        line_up = "˚", -- Option+k
      },
    },
  },
}
