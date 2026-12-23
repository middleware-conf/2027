---
title: Organizing committee
---

{% for group in site.data.organizers %}
<h2>{{ group.role }}</h2>
{% include people.html role=group.role %}
{% endfor %}
