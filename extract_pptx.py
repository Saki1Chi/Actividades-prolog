from pptx import Presentation
import sys

path = sys.argv[1] if len(sys.argv) > 1 else r'C:\Users\Masao\Desktop\General\Escuela\paradigmas_programacion\hasckell\Unidad 1 programacion lógica y funcional.pptx'

try:
    prs = Presentation(path)
except Exception as e:
    # Try alternate filename without accent
    try:
        path2 = r'C:\Users\Masao\Desktop\General\Escuela\paradigmas_programacion\hasckell\Unidad 1 programacion logica y funcional.pptx'
        prs = Presentation(path2)
    except Exception as e2:
        print("ERROR opening file:", e)
        print("Also tried:", e2)
        sys.exit(1)

total_slides = len(prs.slides)
print(f"Total slides: {total_slides}")
print()

for slide_num, slide in enumerate(prs.slides, 1):
    print(f"=== SLIDE {slide_num} ===")
    for shape in slide.shapes:
        if hasattr(shape, "text_frame"):
            for para in shape.text_frame.paragraphs:
                text = para.text.strip()
                if text:
                    print(text)
        # Handle tables
        if shape.shape_type == 19:
            table = shape.table
            for row in table.rows:
                for cell in row.cells:
                    if cell.text.strip():
                        print("[TABLE CELL]", cell.text.strip())
    print()
