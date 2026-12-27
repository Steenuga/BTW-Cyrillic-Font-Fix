package uafont.mixin;

import net.minecraft.class_370;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.Shadow;
import org.spongepowered.asm.mixin.injection.*;

/** class_370 = FontRenderer (intermediary-імена Legacy Fabric 1.6.4). */
@Mixin(targets = "net.minecraft.class_370", remap = false)
public abstract class FontRendererMixin {
    @Shadow(remap = false) private float field_1149;    // posX
    @Shadow(remap = false) private float field_1150;    // posY
    @Shadow(remap = false) private boolean field_1151;  // unicodeFlag
    @Shadow(remap = false) private float method_952(int index, char c, boolean italic) { throw new AssertionError(); }

    /** getCharWidth: прибирає обмеження "права межа > 7 = уся клітинка" (права межа не буває > 15). */
    @ModifyConstant(method = "method_949(C)I", constant = @Constant(intValue = 7), remap = false)
    private int uafont$fullWidth(int seven) {
        return 15;
    }

    /** renderStringAtPos: гра зсуває тінь не-ASCII символів назад під літеру; компенсуємо. */
    @Redirect(method = "method_959(Ljava/lang/String;Z)V",
              at = @At(value = "INVOKE", target = "Lnet/minecraft/class_370;method_952(ICZ)F", remap = false),
              remap = false)
    private float uafont$keepShadow(class_370 self, int index, char c, boolean italic,
                                    String text, boolean shadow) {
        float fix = shadow && !field_1151 && index <= 0 ? 1.0F : 0.0F;
        field_1149 += fix;
        field_1150 += fix;
        float advance = method_952(index, c, italic);
        field_1149 -= fix;
        field_1150 -= fix;
        return advance;
    }
}
