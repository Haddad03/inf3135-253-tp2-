#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "timeseries.h"

// Constants
// ---------

#define HELP "Usage: tempo SUBCOMMAND\n\
Displays information about a timeseries.\n\
\n\
SUBCOMMAND is mandatory and must take one of the following values:\n\
  describe: describes the timeseries\n\
  help: shows this message\n\
  interpolate [-s|--step N[smh]]: interpolates values\n\
      -s, --step: step size (e.g., 1s, 5m, 2h). Default: 1s\n\
  show: list the observations of the timeseries\n\
\n\
A timeseries is a text stream that must satisfy the following syntax:\n\
\n\
  1. The first line must contain a valid reference datetime with format\n\
       YYYY-mm-DDTHH:MM:SS\n\
     where YYYY are the 4 digits for the year,\n\
           mm are the 2 digits for the month,\n\
           DD are the 2 digits for the day,\n\
           HH are the 2 digits for the hour,\n\
           MM are the 2 digits for the minutes and\n\
           SS are the 2 digits for the seconds\n\
  2. Each of the remaining line must contain an observation, given with the\n\
     format\n\
       OFFSET VALUE\n\
     where OFFSET is a positive integer indicating the number of seconds offset\n\
                  with respect to the reference datetime and\n\
           VALUE is an integer\n"

// Help functions
// --------------

/**
 * Reports that too many arguments have been provided to a subcommand
 *
 * @param subcommand  The subcommand that received too many arguments
 */
void report_too_many_arguments(const char* subcommand) {
  fprintf(stderr, "error: too many arguments to '%s' subcommand\n", subcommand);
  exit(1);
}

/**
 * Runs the 'describe' subcommand
 *
 * @param argc  The number of arguments
 * @param argv  The arguments
 */
void run_describe(int argc, char* argv[]) {
  (void)argv;
  if (argc > 2) {
    report_too_many_arguments("describe");
  }
  struct Timeseries timeseries;
  timeseries_initialize_from_stdin(&timeseries);
  timeseries_print_stats(&timeseries);
  timeseries_delete(&timeseries);
}

/**
 * Runs the 'show' subcommand
 *
 * @param argc  The number of arguments
 * @param argv  The arguments
 */
void run_show(int argc, char* argv[]) {
  (void)argv;
  if (argc > 2) {
    report_too_many_arguments("show");
  }
  struct Timeseries timeseries;
  timeseries_initialize_from_stdin(&timeseries);
  timeseries_print_observations(&timeseries);
  timeseries_delete(&timeseries);
}

/**
 * Parses a step string in the format N[smh]
 *
 * Returns the step in seconds. Exits with code 1 if the format is invalid.
 *
 * @param step_str  The step string to parse (e.g., "5s", "10m", "2h")
 * @return          The step in seconds
 */
unsigned int parse_step(const char* step_str) {
  int n;
  char unit;
  char extra;
  
  // Try to parse "N" followed by a unit character
  int parsed = sscanf(step_str, "%d%c%c", &n, &unit, &extra);
  
  // Must have exactly 2 fields (number and unit)
  if (parsed != 2) {
    fprintf(stderr, "error: invalid step format '%s'\n", step_str);
    exit(1);
  }
  
  // Number must be strictly positive
  if (n <= 0) {
    fprintf(stderr, "error: step must be positive (got %d)\n", n);
    exit(1);
  }
  
  // Convert to seconds based on unit
  unsigned int seconds;
  switch (unit) {
    case 's':
      seconds = (unsigned int)n;
      break;
    case 'm':
      seconds = (unsigned int)n * 60;
      break;
    case 'h':
      seconds = (unsigned int)n * 3600;
      break;
    default:
      fprintf(stderr, "error: invalid step unit '%c' (must be s, m, or h)\n", unit);
      exit(1);
  }
  
  return seconds;
}

/**
 * Runs the 'interpolate' subcommand
 *
 * @param argc  The number of arguments
 * @param argv  The arguments
 */
void run_interpolate(int argc, char* argv[]) {
  unsigned int step = 1;  // Default: 1 second
  
  // Parse options
  int i = 2;  // Start after "interpolate"
  while (i < argc) {
    if (strcmp(argv[i], "-s") == 0 || strcmp(argv[i], "--step") == 0) {
      // Check if there's an argument after the option
      if (i + 1 >= argc) {
        fprintf(stderr, "error: option -s requires an argument\n");
        exit(1);
      }
      step = parse_step(argv[i + 1]);
      i += 2;  // Skip option and its value
    } else {
      fprintf(stderr, "error: unknown option '%s'\n", argv[i]);
      exit(1);
    }
  }
  
  struct Timeseries timeseries;
  timeseries_initialize_from_stdin(&timeseries);
  timeseries_print_interpolated(&timeseries, step);
  timeseries_delete(&timeseries);
}

/**
 * Reports that an unrecognized subcommand has been provided
 *
 * @param subcommand  The provided subcommand
 */
void report_unrecognized_subcommand(const char* subcommand) {
  fprintf(stderr, "error: unrecognized subcommand '%s'", subcommand);
  exit(1);
}

// Main
// ----

/**
 * Main function
 *
 * @param argc  The number of parsed arguments
 * @param argv  The arguments
 * @return      0 if usage is normal, 1 otherwise
 */
int main(int argc, char *argv[]) {
  if (argc >= 2) {
    const char* subcommand = argv[1];
    if (strcmp(subcommand, "describe") == 0)
      run_describe(argc, argv);
    else if (strcmp(subcommand, "help") == 0) {
      if (argc > 2) {
        report_too_many_arguments("help");
      }
      printf(HELP);
    }
    else if (strcmp(subcommand, "interpolate") == 0)
      run_interpolate(argc, argv);
    else if (strcmp(subcommand, "show") == 0)
      run_show(argc, argv);
    else
      report_unrecognized_subcommand(subcommand);
    return 0;
  }
  fprintf(stderr, "error: subcommand is mandatory\n");
  return 1;
}
