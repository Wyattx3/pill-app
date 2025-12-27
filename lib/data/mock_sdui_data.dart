const Map<String, dynamic> mockSduiData = {
  "screen": "home",
  "widgets": [
    {
      "type": "toggle_header",
      "data": {
        "left_label": "I want to speak",
        "right_label": "I want to listen"
      }
    },
    {
      "type": "spacer",
      "data": {
        "height": 30
      }
    },
    {
      "type": "match_card",
      "data": {
        "title": "Finding a Match",
        "subtitle": "Connect with someone who understands.",
        "action": "start_search"
      }
    },
    {
      "type": "spacer",
      "data": {
        "height": 20
      }
    },
    {
      "type": "dashboard_grid",
      "data": {
        "items": [
          {
            "title": "Mood",
            "icon": "mood",
            "color": "0xFF8B5CF6"
          },
          {
            "title": "Journal",
            "icon": "book",
            "color": "0xFF10B981"
          }
        ]
      }
    }
  ]
};

