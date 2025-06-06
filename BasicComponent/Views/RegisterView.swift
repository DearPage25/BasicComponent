//
//  RegisterView.swift
//  BasicComponent
//
//  Created by Odalmi Rafael Paulino Pena on 8/14/25.
//

import SwiftUI

struct RegisterView: View {
  @State private var username = ""
  @State private var email = ""
  @State private var password = ""
  @State private var rememberMe = false
  
  @State private var showingUsernameError = false
  @State private var showingEmailError = false
  
    var isFormValid: Bool {
      let isUsernameValid = username.count >= 3
      let isEmailValid = email.contains("@")
      return isEmailValid && isUsernameValid
    }
  
    var body: some View {
      Form {
        Section(header: Text("Informacion personal")){
          TextField("Nombre de usuario", text: $username)
            .autocorrectionDisabled()
            .onChange(of: username) {showingUsernameError = username.count < 3
            }
          if showingUsernameError {
            Text("El nombre de usuario debe tener al menos 3 caracteres.")
              .foregroundColor(.red)
              .font(.caption)
          }
          TextField("Correo electronico", text: $email)
            .autocorrectionDisabled()
            .textInputAutocapitalization(.never)
            .onChange(of: email){
              showingEmailError = !email.contains("@")
            }
            if showingEmailError {
              Text("El correo electrónico no es válido.")
                .foregroundStyle(.red)
                .font(.caption)
          }
        }
        

        
        Section(header: Text("Credenciales de Acceso")) {
          SecureField("Contrase;a", text: $password)
        }
        Section{
          Toggle("Recordarme", isOn: $rememberMe)
        }
        Section {
          Button("Registrarse"){
            print("Usuario: \(username)")
            print("Email: \(email)")
            print("Contrase;a: \(password)")
            print("Recordar: \(rememberMe)")
          }
          .disabled(!isFormValid)
          .opacity(isFormValid ? 1.0 : 0.5)
        }
      }
      .navigationTitle("Registro")
    }
}

#Preview {
    RegisterView()
}
