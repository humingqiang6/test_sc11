class Puppet:
    """
    Clase Puppet para gestionar usuarios del sistema.
    """
    
    def __init__(self):
        """Inicializa la clase Puppet."""
        self.usuarios = {}
    
    def crear_usuario(self, nombre, uid=None, grupo=None, home=None, shell='/bin/bash'):
        """
        Crea un nuevo usuario en el sistema.
        
        Args:
            nombre (str): Nombre del usuario
            uid (int, optional): ID del usuario
            grupo (str, optional): Grupo principal del usuario
            home (str, optional): Directorio home del usuario
            shell (str, optional): Shell del usuario
            
        Returns:
            bool: True si se creó exitosamente, False en caso contrario
        """
        if nombre in self.usuarios:
            print(f"El usuario {nombre} ya existe.")
            return False
        
        # Datos del usuario
        datos_usuario = {
            'nombre': nombre,
            'uid': uid,
            'grupo': grupo,
            'home': home,
            'shell': shell
        }
        
        self.usuarios[nombre] = datos_usuario
        print(f"Usuario {nombre} creado exitosamente.")
        return True
    
    def eliminar_usuario(self, nombre):
        """
        Elimina un usuario del sistema.
        
        Args:
            nombre (str): Nombre del usuario a eliminar
            
        Returns:
            bool: True si se eliminó exitosamente, False en caso contrario
        """
        if nombre not in self.usuarios:
            print(f"El usuario {nombre} no existe.")
            return False
        
        del self.usuarios[nombre]
        print(f"Usuario {nombre} eliminado exitosamente.")
        return True
    
    def listar_usuarios(self):
        """
        Lista todos los usuarios del sistema.
        
        Returns:
            dict: Diccionario con todos los usuarios
        """
        return self.usuarios
    
    def obtener_usuario(self, nombre):
        """
        Obtiene la información de un usuario específico.
        
        Args:
            nombre (str): Nombre del usuario
            
        Returns:
            dict: Información del usuario o None si no existe
        """
        return self.usuarios.get(nombre)
    
    def modificar_usuario(self, nombre, **kwargs):
        """
        Modifica la información de un usuario existente.
        
        Args:
            nombre (str): Nombre del usuario a modificar
            **kwargs: Atributos a modificar (uid, grupo, home, shell)
            
        Returns:
            bool: True si se modificó exitosamente, False en caso contrario
        """
        if nombre not in self.usuarios:
            print(f"El usuario {nombre} no existe.")
            return False
        
        # Actualizar solo los campos proporcionados
        for campo, valor in kwargs.items():
            if campo in ['uid', 'grupo', 'home', 'shell']:
                self.usuarios[nombre][campo] = valor
        
        print(f"Usuario {nombre} modificado exitosamente.")
        return True


# Ejemplo de uso
if __name__ == "__main__":
    # Crear instancia de Puppet
    puppet = Puppet()
    
    # Crear algunos usuarios
    puppet.crear_usuario("juan", uid=1001, grupo="users", home="/home/juan")
    puppet.crear_usuario("ana", uid=1002, grupo="users", home="/home/ana", shell="/bin/zsh")
    puppet.crear_usuario("pedro", uid=1003)
    
    # Listar usuarios
    print("\nUsuarios creados:")
    for nombre, datos in puppet.listar_usuarios().items():
        print(f"- {nombre}: {datos}")
    
    # Modificar un usuario
    puppet.modificar_usuario("juan", shell="/bin/zsh", grupo="developers")
    
    # Obtener información de un usuario
    print(f"\nInformación de ana: {puppet.obtener_usuario('ana')}")
    
    # Eliminar un usuario
    puppet.eliminar_usuario("pedro")
    
    print(f"\nUsuarios después de eliminar a pedro: {puppet.listar_usuarios()}")