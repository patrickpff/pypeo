import click
from pypeo.core.algorithms_loader import load_algorithm
import json

@click.group()
def cli():
    """Pypeo Command Line Interface."""
    pass

@click.command()
@click.argument("algorithm")
@click.option("--params", default="{}", help="JSON string of parameters for the algorithm.")
def run(algorithm, params):
    """Run a specified algorithm with given parameters."""
    algo_module = load_algorithm(algorithm)
    params_dict = json.loads(params)
    result = algo_module.run(**params_dict)
    click.echo(f"Result: {result}")

# Register commands
cli.add_command(run)

if __name__ == "__main__":
    cli()
