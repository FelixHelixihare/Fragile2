extends Sprite2D

@export var shardsNumber = 20 #Number of breakpoints # (int, 200)
@export var threshold: float = 10.0
@export var min_impulse: float = 50.0
@export var max_impulse: float = 200.0
@export var lifetime: float = 5.0
@export var displayTriangles = false #debugging: display sprite triangulation
const Shard = preload("res://Shard.tscn")

var triangles = []
var shards = []
@onready var tween = $Tween

func _ready():
	var _rect = self.get_rect()
	var points = []
	
	points.append(_rect.position)
	points.append(_rect.position + Vector2(_rect.size.x, 0))
	points.append(_rect.position + Vector2(0, _rect.size.y))
	points.append(_rect.end)
	
	for i in shardsNumber:
		var p = _rect.position + Vector2(randf_range(0, _rect.size.x), randf_range(_rect.size.y, 0))
		
		if p.x < _rect.position.x + threshold:
			p.x = _rect.position.x
		elif p.x > _rect.end.x - threshold:
			p.x = _rect.end.x
		if p.y < _rect.position.y + threshold:
			p.y = _rect.position.y
		elif p.y > _rect.end.y- threshold:
			p.y = _rect.end.y
		points.append(p)
		
		#calculate Triangles
	var delaunay = Geometry.triangulate_delaunay(points)
	for i in range(0, delaunay.size(), 3):
		triangles.append([points[delaunay[i+2]], points[delaunay[i+1]], points[delaunay[i]]])
	
	for t in triangles:
		var center = Vector2((t[0].x + t[1].x + t[2].x)/3.0,(t[0].y + t[1].y + t[2].y)/3.0)
		
		var shard = Shard.instantiate()
		shard.position = center
		shard.hide()
		shards.append(shard)
		
		shard.get_node("Polygon2D").texture = texture
		shard.get_node("Polygon2D").polygon = t
		shard.get_node("Polygon2D").position = -center
		
#		var shrunkTriangles = Geometry.offset_polygon_2d(t, -2)
#		if shrunkTriangles.size() > 0:
#			shard.get_node("CollisionPolygon2D").polygon = shrunkTriangles[0]
#		else: shard.get_node("CollisionPolygon2D").polygon = t
#		shard.get_node("CollisionPolygon2D").position = -center
		
	update()
	call_deferred("addShards")

func addShards():
	for s in shards:
		add_child(s)

func shatter():
	self_modulate.a = 0
	for s in shards:
		var direction = Vector2.UP.rotated(randf_range(0,2*PI))
		var impulse = randf_range(min_impulse, max_impulse)
		s.apply_central_impulse(direction * impulse)
#		s.get_node("CollisionPolygon2D").disabled = false
		s.show()
	tween.interpolate_property(self,"modulate",Color(1,1,1,1),Color(1,1,1,0),lifetime,Tween.TRANS_LINEAR,Tween.EASE_IN_OUT)
	tween.start()

func _on_Tween_completed(_object, _key):
	queue_free()

func _draw():
	if displayTriangles:
		for i in triangles:
			draw_line(i[0],i[1],Color.WHITE)
			draw_line(i[1],i[2],Color.WHITE)
			draw_line(i[2],i[0],Color.WHITE)
