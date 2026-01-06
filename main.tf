# definiujemy providera w tym wypadku local i null
terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.4"
    }
    null = {
      source  = "hashicorp/null"
      version = "~> 3.2"
    }
  }
}
provider "local" {}
provider "null" {}

# resource to te obiekty ktore dodajemy usuwamy lub chcemu zmienic
# w tym przypadku tworzymy pusty resorc ktory daje nam mozliwosc odpalenia komendy i zapisanie wyniku do plilku ktory wskarzemy
resource "null_resource" "echo_tresc" {
  provisioner "local-exec" {
    command     = "echo ${var.tekst_do_wpisania} > /home/lukaszb/GIT/terra-local2/raw_test.txt"
    interpreter = ["/bin/bash", "-c"]
  }
}
# data to wszystko to co istnieje ale chcemu odczytac dane ktore posiada
# odczytujemy dane z pliku tymczasowego ktory zdefiniowalismy wczesniej
data "local_file" "dane_tymczasowe" {
  depends_on = [null_resource.echo_tresc]
  filename   = var.pliktymczasowy
}
# tu definiujemy plik ktory finalnie bedzie zawieral nasze dane
resource "local_file" "dane_test" {
  depends_on      = [data.local_file.dane_tymczasowe]
  filename        = var.plikdane
  content         = <<-EOT
  ======================================
  Tu podamy dane:

  ${data.local_file.dane_tymczasowe.content}

  --koniec przekazu--
  ==========================================
    EOT
  file_permission = "0777"
}

