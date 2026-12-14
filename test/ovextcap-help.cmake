foreach(option --help -h)
	execute_process(COMMAND "${OVEXTCAP}" "${option}"
		RESULT_VARIABLE result OUTPUT_VARIABLE output ERROR_VARIABLE error)
	if(NOT result STREQUAL "0" OR NOT output MATCHES "Usage:.*ovextcap" OR NOT output MATCHES "--extcap-interfaces" OR error)
		message(FATAL_ERROR "${option} failed: exit=${result}\nstdout=${output}\nstderr=${error}")
	endif()
endforeach()
