package cl.iplacex;

public class App {

    public static void main(String[] args) {
        Producto producto = new Producto("Teclado", 10);
        InventarioService servicio = new InventarioService();

        servicio.registrarEntrada(producto, 5);
        servicio.registrarSalida(producto, 3);

        System.out.println("Inventario iniciado correctamente");
        System.out.println("Producto: " + producto.getNombre());
        System.out.println("Stock final: " + producto.getStock());
    }
}