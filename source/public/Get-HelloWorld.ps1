function Get-HelloWorld
{
    <#
        .SYNOPSIS
            Returns a hello world greeting.

        .DESCRIPTION
            Returns the string 'Hello, World!'. It reads nothing and changes nothing, so it's a quick way to check
            that the module built, imported and runs.

        .EXAMPLE
            Get-HelloWorld

            #### DESCRIPTION
            Gets the greeting.

            #### OUTPUT
            Hello, World!

        .NOTES
            Author: Adrian Andersson
    #>

    [CmdletBinding()]
    [OutputType([string])]
    PARAM()
    begin{
        #Return the script name when running verbose, makes it tidier
        write-verbose "===========Executing $($MyInvocation.InvocationName)==========="
        #Return the sent variables when running debug
        Write-Debug "BoundParams: $($MyInvocation.BoundParameters|Out-String)"
    }
    process{
        'Hello, World!'
    }
}
