package bean;

/**
 * @author:明朝
 * @date :2022/3/2 9:22
 */
public class productCombo {
    private int productCombo_id;
    private int combo_id;
    private int product_id;
    private int useCount;

    public int getProductCombo_id() {
        return productCombo_id;
    }

    public void setProductCombo_id(int productCombo_id) {
        this.productCombo_id = productCombo_id;
    }

    public int getCombo_id() {
        return combo_id;
    }

    public void setCombo_id(int combo_id) {
        this.combo_id = combo_id;
    }

    public int getProduct_id() {
        return product_id;
    }

    public void setProduct_id(int product_id) {
        this.product_id = product_id;
    }

    public int getUseCount() {
        return useCount;
    }

    public void setUseCount(int useCount) {
        this.useCount = useCount;
    }

    public productCombo() {
    }

    public productCombo(int productCombo_id, int combo_id, int product_id, int useCount) {
        this.productCombo_id = productCombo_id;
        this.combo_id = combo_id;
        this.product_id = product_id;
        this.useCount = useCount;
    }

    @Override
    public String toString() {
        return "productCombo{" +
                "productCombo_id=" + productCombo_id +
                ", combo_id=" + combo_id +
                ", product_id=" + product_id +
                ", useCount=" + useCount +
                '}';
    }
}
