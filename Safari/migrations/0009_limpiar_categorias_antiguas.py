from django.db import migrations

def limpiar_categorias_detalle(apps, schema_editor):
    with schema_editor.connection.cursor() as cursor:
        # 1. Obtener mapa de codigo -> id desde Safari_categoria
        cursor.execute("SELECT id, codigo FROM Safari_categoria;")
        categorias = {row[1].strip().lower(): row[0] for row in cursor.fetchall() if row[1]}

        # 2. Reemplazar textos antiguos en Safari_detallepedido.categoria_id por su ID numérico
        for codigo, cat_id in categorias.items():
            cursor.execute(
                "UPDATE Safari_detallepedido SET categoria_id = %s WHERE categoria_id = %s;",
                [cat_id, codigo]
            )

        # 3. Cualquier otro texto no numérico que haya quedado huérfano lo pasamos a NULL
        cursor.execute(
            "UPDATE Safari_detallepedido SET categoria_id = NULL WHERE categoria_id NOT REGEXP '^[0-9]+$';"
        )

class Migration(migrations.Migration):

    dependencies = [
        ('Safari', '0008_remove_empleado_pass_plain_empleado_password_and_more'),
    ]

    operations = [
        migrations.RunPython(limpiar_categorias_detalle, migrations.RunPython.noop),
    ]
