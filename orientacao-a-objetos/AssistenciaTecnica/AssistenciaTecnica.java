import java.util.Scanner;

public class AssistenciaTecnica {

    public static void main(String[] args) {
        Scanner l = new Scanner(System.in);
        int opcao = 0;
        GerenciadorServicos g = new GerenciadorServicos();

        while (opcao != 6) {
        exibirCabecalho();
        exibirMenu();

        opcao = l.nextInt();
        l.nextLine();


            switch (opcao) {
                case 1 -> {
                    Servico s = cadastrarServico(l, g);
                    g.adicionarServico(s);

                }

                case 2 -> {
                    g.listarServicos();
                }

                case 3 -> {
                    avaliarValor(l, g);
                }

                case 4 -> {
                    atualizarStatus(l, g);
                }

                case 5 -> {
                    entregarServico(l, g);

                }

                case 6 -> {
                    break;
                }

                default -> {
                    System.out.println("Opção invalida");
                }


            }
        }


    }

    private static void exibirCabecalho() {
        System.out.println("==========================");
        System.out.println("-- ASSISTÊNCIA TÉCNICA --");
        System.out.println("==========================");

    }

    private static void exibirMenu() {
        System.out.println("1- REGISTRAR NOVO SERVIÇO");
        System.out.println("2- SERVIÇOS NÃO ENTREGUES");
        System.out.println("3- AVALIAR SERVIÇO");
        System.out.println("4- ALTERAR STATUS");
        System.out.println("5- FINALIZAR SERVIÇO");
        System.out.println("6- SAIR");

        System.out.println("SELECIONE A OPÇÃO DESEJADA:");

    }

    private static Servico cadastrarServico (Scanner l , GerenciadorServicos s) {
        System.out.println("Digite seu nome:");
        String nome = l.nextLine();
        System.out.println("Digite o nome do aparelho:");
        String nomeAparelho = l.nextLine();
        System.out.println("Descreva o problema:");
        String descricao = l.nextLine();

        return new Servico(nome , nomeAparelho , descricao);

    }



    private static void avaliarValor (Scanner l , GerenciadorServicos s) {
        System.out.println("Digite o OS:");
        int os = l.nextInt();
        l.nextLine();
        System.out.println("Digite o valor do serviço:");
        Double valor = l.nextDouble();

        s.avaliarServico(os , valor);
    }

    private static void atualizarStatus (Scanner l , GerenciadorServicos s) {
        System.out.println("Digite o OS:");
        int os = l.nextInt();
        l.nextLine();


        System.out.println("Digite o novo status do serviço: (AGUARDANDO PECA`, `EM CONSERTO`, `PRONTO`");
        String status = l.nextLine();

        s.atualizarStatus(os , status);
    }

    private static void entregarServico(Scanner l ,GerenciadorServicos s ) {
        System.out.println("Digite o OS para entregar o serviço:");
        int os = l.nextInt();

        s.entregarServico(os);
    }



}
