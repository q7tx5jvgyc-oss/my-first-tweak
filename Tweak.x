#import <UIKit/UIKit.h>

// إعلان واجهة القائمة العائمة لتفادي أخطاء التجميع
@interface MustacheMenu : UIView
@property (nonatomic, strong) UIButton *floatingButton;
@property (nonatomic, strong) UIView *menuView;
@property (nonatomic, strong) UISlider *speedSlider;
@property (nonatomic, strong) UILabel *speedLabel;
@end

@implementation MustacheMenu

- (instancetype)init {
    self = [super initWithFrame:[UIScreen mainScreen].bounds];
    if (self) {
        // تجنب حجب اللمس عن التطبيق الخلفي إلا عند فتح القائمة
        self.userInteractionEnabled = YES;
        [self createFloatingButton];
        [self createMainMenu];
    }
    return self;
}

// 1. إنشاء الزر العائم (على شكل شنب وعليه اسم موستاش)
- (void)createFloatingButton {
    self.floatingButton = [UIButton buttonWithType:UIButtonTypeCustom];
    self.floatingButton.frame = CGRectMake(20, 200, 90, 50);
    self.floatingButton.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.7];
    self.floatingButton.layer.cornerRadius = 25;
    self.floatingButton.layer.borderWidth = 1.5;
    self.floatingButton.layer.borderColor = [UIColor goldColor].CGColor; // لون فخم للشنب
    
    // إضافة نص اسم موستاش وإيموجي الشنب 👨🏻‍🦰
    [self.floatingButton setTitle:@"👨🏻‍🦰 موستاش" forState:UIControlStateNormal];
    self.floatingButton.titleLabel.font = [UIFont boldSystemFontOfSize:12];
    [self.floatingButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    
    // إضافة خاصية السحب (نقل الزر في أي مكان بالشاشة)
    UIPanGestureRecognizer *panGesture = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(handlePan:)];
    [self.floatingButton addGestureRecognizer:panGesture];
    
    // عند الضغط على الزر يفتح القائمة
    [self.floatingButton addTarget:self action:@selector(toggleMenu) overrideUserInterfaceStyle:UIControlStateNormal];
    
    [[UIApplication sharedApplication].keyWindow addSubview:self.floatingButton];
}

// 2. إنشاء القائمة الرئيسية المنبثقة والأزرار بالداخل
- (void)createMainMenu {
    self.menuView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 280, 420)];
    self.menuView.center = [UIScreen mainScreen].bounds.origin;
    self.menuView.backgroundColor = [[UIColor darkGrayColor] colorWithAlphaComponent:0.95];
    self.menuView.layer.cornerRadius = 20;
    self.menuView.layer.shadowColor = [UIColor blackColor].CGColor;
    self.menuView.layer.shadowOpacity = 0.5;
    self.menuView.layer.shadowRadius = 10;
    self.menuView.hidden = YES; // مخفية في البداية
    
    // عنوان القائمة
    UILabel *titleLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, 10, 280, 30)];
    titleLabel.text = @"🔥 قائمة موستاش الفخمة 🔥";
    titleLabel.textColor = [UIColor whiteColor];
    titleLabel.textAlignment = NSTextAlignmentCenter;
    titleLabel.font = [UIFont boldSystemFontOfSize:16];
    [self.menuView addSubview:titleLabel];
    
    // --- الأزرار والخيارات داخل القائمة ---
    
    // زر إضافة نقرات
    UIButton *btn1 = [self createMenuButtonWithTitle:@"➕ إضافة نقرات مخصصة" yPosition:60];
    [btn1 addTarget:self action:@selector(actionClick) forControlEvents:UIControlEventTouchUpInside];
    
    // زر نقرات حقيقية
    UIButton *btn2 = [self createMenuButtonWithTitle:@"🎯 وضع النقرات الحقيقية" yPosition:110];
    [btn2 addTarget:self action:@selector(actionRealClick) forControlEvents:UIControlEventTouchUpInside];
    
    // زر وضع سحب الحظ
    UIButton *btn3 = [self createMenuButtonWithTitle:@"🎰 وضع سحب الحظ" yPosition:160];
    [btn3 addTarget:self action:@selector(actionLuck) forControlEvents:UIControlEventTouchUpInside];
    
    // زر وضع التشبيص
    UIButton *btn4 = [self createMenuButtonWithTitle:@"⚡ وضع التشبيص التلقائي" yPosition:210];
    [btn4 addTarget:self action:@selector(actionTshbees) forControlEvents:UIControlEventTouchUpInside];
    
    // --- شريط عداد السرعة (Slider) ---
    UILabel *sliderTitle = [[UILabel alloc] initWithFrame:CGRectMake(20, 270, 240, 20)];
    sliderTitle.text = @"⏱️ التحكم في سرعة الأوتو:";
    sliderTitle.textColor = [UIColor lightGrayColor];
    sliderTitle.font = [UIFont systemFontOfSize:12];
    [self.menuView addSubview:sliderTitle];
    
    self.speedSlider = [[UISlider alloc] initWithFrame:CGRectMake(20, 295, 240, 30)];
    self.speedSlider.minimumValue = 1.0;
    self.speedSlider.maximumValue = 10.0;
    self.speedSlider.value = 5.0; // السرعة الافتراضية
    [self.speedSlider addTarget:self action:@selector(sliderValueChanged:) forControlEvents:UIControlEventValueChanged];
    [self.menuView addSubview:self.speedSlider];
    
    self.speedLabel = [[UILabel alloc] initWithFrame:CGRectMake(20, 325, 240, 20)];
    self.speedLabel.text = @"السرعة الحالية: 5x";
    self.speedLabel.textColor = [UIColor yellowColor];
    self.speedLabel.textAlignment = NSTextAlignmentCenter;
    self.speedLabel.font = [UIFont systemFontOfSize:12];
    [self.menuView addSubview:self.speedLabel];
    
    // زر إغلاق القائمة
    UIButton *closeBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    closeBtn.frame = CGRectMake(20, 365, 240, 35);
    closeBtn.backgroundColor = [UIColor redColor];
    closeBtn.layer.cornerRadius = 10;
    [closeBtn setTitle:@"إغلاق القائمة" forState:UIControlStateNormal];
    [closeBtn addTarget:self action:@selector(toggleMenu) forControlEvents:UIControlEventTouchUpInside];
    [self.menuView addSubview:closeBtn];
    
    [[UIApplication sharedApplication].keyWindow addSubview:self.menuView];
}

// دالة مساعدة لإنشاء أزرار القائمة المتناسقة
- (UIButton *)createMenuButtonWithTitle:(NSString *)title yPosition:(CGFloat)y {
    UIButton *btn = [UIButton buttonWithType:UIButtonTypeCustom];
    btn.frame = CGRectMake(20, y, 240, 40);
    btn.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.5];
    btn.layer.cornerRadius = 10;
    btn.layer.borderWidth = 0.5;
    btn.layer.borderColor = [UIColor lightGrayColor].CGColor;
    [btn setTitle:title forState:UIControlStateNormal];
    btn.titleLabel.font = [UIFont systemFontOfSize:14];
    [self.menuView addSubview:btn];
    return btn;
}

// أنيميشن حركة السحب للزر العائم
- (void)handlePan:(UIPanGestureRecognizer *)gesture {
    CGPoint translation = [gesture translationInView:self.superview];
    gesture.view.center = CGPointMake(gesture.view.center.x + translation.x, gesture.view.center.y + translation.y);
    [gesture setTranslation:CGPointZero inView:self.superview];
}

// أنيميشن فتح وإغلاق القائمة بسلاسة (Fade In/Out)
- (void)toggleMenu {
    if (self.menuView.hidden) {
        self.menuView.alpha = 0;
        self.menuView.hidden = NO;
        [UIView animateWithDuration:0.3 animations:^{
            self.menuView.alpha = 1;
        }];
    } else {
        [UIView animateWithDuration:0.3 animations:^{
            self.menuView.alpha = 0;
        } completion:^(BOOL finished) {
            self.menuView.hidden = YES;
        }];
    }
}

// تحديث نص السرعة عند تحريك السلايدر
- (void)sliderValueChanged:(UISlider *)sender {
    int speed = (int)sender.value;
    self.speedLabel.text = [NSString stringWithFormat:@"السرعة الحالية: %dx", speed];
}

// --- تنفيذ أوامر الأزرار (تظهر تنبيهات عند الضغط عليها لتأكيد العمل) ---
- (void)actionClick { [self showAlertWithTitle:@"إضافة نقرات" message:@"تم تفعيل وضع النقرات المخصصة بنجاح!"]; }
- (void)actionRealClick { [self showAlertWithTitle:@"نقرات حقيقية" message:@"تم تفعيل محاكاة النقرات البشرية الحقيقية!"]; }
- (void)actionLuck { [self showAlertWithTitle:@"وضع سحب الحظ" message:@"تم تشغيل سكربت سحب وتدوير الحظ التلقائي!"]; }
- (void)actionTshbees { [self showAlertWithTitle:@"وضع التشبيص" message:@"تم تفعيل وضع التشبيص الخارق بنجاح! 🔥"]; }

- (void)showAlertWithTitle:(NSString *)title message:(NSString *)msg {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:title message:msg preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"تم" style:UIAlertActionStyleDefault handler:nil]];
    [[UIApplication sharedApplication].keyWindow.rootViewController presentViewController:alert animated:YES completion:nil];
}

@end

// حقن القائمة داخل شاشة التطبيق فور تشغيله
%hook UIViewController
- (void)viewDidAppear:(BOOL)animated {
    %orig;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        MustacheMenu *menu = [[MustacheMenu alloc] init];
    });
}
%end
