Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238217;
	b=alIdOjSEqcRmncPrjgN9fonME3XEGERBdWkPcprj+zdZNQLLw0eacnfSUwOlNRiCIRIY
	 4SGjkWv+4Wji6MKY6/HdQ2SzZhmav/dyrV+CVRGqPYj7gp82AMgPCWNLQDg1NYnIzWPzq
	 6LNvJfrS7p7+rfMa7lUOwM4G6Q55Q5PPHrtbCEvZvUVJNq7KARsFKy7WydKSIXkeK5ufU
	 EwHMlfhiidKldVnDEywccEAvAgZ6+st3oR4Q3lvQKt+ffTu4CARyVn6jQ/X1EnHn899yd
	 ZkNd0W+9wwxF1Y33dMsOVUDGnVdqbCH5w9sOQ5n1NR00jSy0yHYwffFoc9uEjWSFUcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238217;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=90QP6jgtgsSdbXPcIBUgSdl7PORyhXsgq/XnSdf5QZo=;
	b=zwcjx1Fzv28Sf38ID3+GqT/BGc4FyYA9MN120WdQDrp/3wB/PBrDFfxtV81N85R6gE6X
	 ibB9p/OpvtKPrVSV+J++Tsch0nv/xh/KTmVmfuu9BL/A1O8b7OLukGPRpkrg+tLBbVdHk
	 hJcd3fTHab8LEIroV/6TBmN0bV+yPhHd1cYPCcC9/skSCcpp8vhlWTeW2bwIXBUK6/E+d
	 3ip10/+Do6rTF5jijA/NZmgoyGbtvIyAQE1U/GsSVoYJx3txrwFM/MKviHZGyiFMaRXr9
	 S7gY3PndR5L3rWFZAfMixr4JhGkHzhs0KyZSUSCystCVY1xDA0DdU2uQNze/bo3nXCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGiHeAKm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A367606A322;
	Wed,  2 Dec 2026 19:03:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGiHeAKm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1501B1F00893;
	Wed,  2 Dec 2026 19:03:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796238216;
	bh=90QP6jgtgsSdbXPcIBUgSdl7PORyhXsgq/XnSdf5QZo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nGiHeAKm5KSAmsGtyUxYDcnyWqxSH2q8YMrblMs/T71ZBne0XvkXmkVwydfBRU+n3
	 Htyq347hfv5B3pYnRjyZ+oVGWfRFLovLyV1vhQs8imEtBRSFOyvJh7nJ8nbX0Z/PPk
	 HgqKUQJrdgior45DUIEVGZ+Cut6cvQrjxVOxx34RjpX0b+YTA3jRwGaTla3l4IZJSn
	 CQU++n52t9xsvLj0bNivmlwRS1OwgB8mFcOl5eZvVe3LVkTPvJcIQPpKezVJ3u4a91
	 Q/mBdMHDJz7/9rzrNK/Rl2bC9LpZNsDh4LQhCN8yeNJcSYwyMx9heGDKUwILwt14CE
	 jyoFxtdchBOeA==
Date: Wed, 2 Dec 2026 16:03:33 -0300
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1] perf build: Mention NO_* and BUILD_BPF_SKEL=0 flags
 in build messages
Message-ID: <axBrhSL9wWt2ShPj@phoenix2>
References: <20261202185614.3421941-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202185614.3421941-1-irogers@google.com>

On Wed, Dec 02, 2026 at 10:56:14AM -0800, Ian Rogers wrote:
> A few errors in Makefile.config (libelf, libtraceevent, jevents, and old
> Python) already mention the corresponding NO_*=1 flag, but most optional
> dependency warnings and several errors only suggest installing the
> missing package. Mentioning the disable flag directly in each message
> avoids having to grep the Makefiles when building without those
> dependencies.

Reviewed-by: Arnaldo Carvalho de Melo <acme@redhat.com>

- Arnaldo
 
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>  tools/perf/util/PERF-VERSION-GEN | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/tools/perf/util/PERF-VERSION-GEN b/tools/perf/util/PERF-VERSION-GEN
> index d7dc7c28508c0..3ed30e85ba94f 100755
> --- a/tools/perf/util/PERF-VERSION-GEN
> +++ b/tools/perf/util/PERF-VERSION-GEN
> @@ -45,7 +45,7 @@ else
>  	VC=unset
>  fi
>  test "$VN" = "$VC" || {
> -	echo >&2 "  PERF_VERSION = $VN"
> +	test "$quiet" = silent_ || echo >&2 "  PERF_VERSION = $VN"
>  	echo "#define PERF_VERSION \"$VN\"" >$GVF
>  }
>  
> -- 
> 2.53.0
 
> Update Makefile.config and Makefile.perf to mention the corresponding
> flag in optional dependency warnings and errors:
> - NO_BABELTRACE2=1, NO_LIBTRACEEVENT=1, NO_LIBBPF=1, and NO_RUST=1 in
>   the remaining optional $(error ...) messages.
> - NO_LIBDW=1, NO_LIBDEBUGINFOD=1, NO_LIBBPF=1, NO_SDT=1,
>   BUILD_BPF_SKEL=0, NO_SLANG=1, NO_PYTHON_MODULE=1, NO_LIBLLVM=1,
>   NO_LZMA=1, NO_LIBZSTD=1, NO_LIBNUMA=1, NO_BABELTRACE2=1,
>   NO_CAPSTONE=1, NO_JVMTI=1, NO_LIBPFM4=1, NO_RUST=1, and NO_PYLINT=1
>   in the corresponding $(warning ...) messages.
> 
> Also document NO_JEVENTS=1, NO_LIBLLVM, and NO_RUST in the top-of-file
> option comments of Makefile.perf, and fix the LIBUNWIND comment which
> still described it as opt-out after commit 13e17c9ff491 ("perf build:
> Make libunwind opt-in rather than opt-out").
> 
> Suggested-by: Peter Zijlstra <peterz@infradead.org>
> Link: https://lore.kernel.org/all/20261202141307.GL2883950@noisy.programming.kicks-ass.net/
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
>  tools/perf/Makefile.config | 66 +++++++++++++++++++-------------------
>  tools/perf/Makefile.perf   | 10 ++++--
>  2 files changed, 41 insertions(+), 35 deletions(-)
> 
> diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
> index aed2e952c8f3..ba919b6681b8 100644
> --- a/tools/perf/Makefile.config
> +++ b/tools/perf/Makefile.config
> @@ -200,7 +200,7 @@ FEATURE_CHECK_LDFLAGS-libdw := $(LIBDW_LDFLAGS) $(DWARFLIBS)
>  
>  ifneq ($(NO_BABELTRACE2),1)
>    ifeq ($(call get-executable,$(PKG_CONFIG)),)
> -    $(error Error: $(PKG_CONFIG) needed by babeltrace2 is missing on this system, please install it)
> +    $(error Error: $(PKG_CONFIG) needed by babeltrace2 is missing on this system, please install it or build with NO_BABELTRACE2=1)
>    endif
>  endif
>  
> @@ -225,7 +225,7 @@ FEATURE_CHECK_LDFLAGS-libzstd := $(LIBZSTD_LDFLAGS)
>  
>  ifneq ($(NO_LIBTRACEEVENT),1)
>    ifeq ($(call get-executable,$(PKG_CONFIG)),)
> -    $(error Error: $(PKG_CONFIG) needed by libtraceevent is missing on this system, please install it)
> +    $(error Error: $(PKG_CONFIG) needed by libtraceevent is missing on this system, please install it or build with NO_LIBTRACEEVENT=1)
>    endif
>  endif
>  
> @@ -486,7 +486,7 @@ else
>    else
>      ifneq ($(feature-libdw), 1)
>        ifndef NO_LIBDW
> -        $(warning No libdw.h found or old libdw.h found or elfutils is older than 0.160, disables dwarf support. Please install new elfutils-devel/libdw-dev)
> +        $(warning No libdw.h found or old libdw.h found or elfutils is older than 0.160, disables dwarf support. Please install new elfutils-devel/libdw-dev or build with NO_LIBDW=1)
>          NO_LIBDW := 1
>        endif
>      endif # Dwarf support
> @@ -578,7 +578,7 @@ ifndef NO_LIBELF
>        CFLAGS += -DHAVE_DEBUGINFOD_SUPPORT
>        EXTLIBS += -ldebuginfod
>      else
> -      $(warning No elfutils/debuginfod.h found, no debuginfo server support, please install libdebuginfod-dev/elfutils-debuginfod-client-devel or equivalent)
> +      $(warning No elfutils/debuginfod.h found, no debuginfo server support, please install libdebuginfod-dev/elfutils-debuginfod-client-devel or equivalent, or build with NO_LIBDEBUGINFOD=1)
>      endif
>    endif
>  
> @@ -599,11 +599,11 @@ ifndef NO_LIBELF
>            $(call detected,CONFIG_LIBBPF)
>            $(call detected,CONFIG_LIBBPF_DYNAMIC)
>          else
> -          $(error Error: No libbpf devel library found or older than v1.0, please install/update libbpf-devel)
> +          $(error Error: No libbpf devel library found or older than v1.0, please install/update libbpf-devel or build with NO_LIBBPF=1)
>          endif
>        else
>          ifeq ($(NO_ZLIB), 1)
> -          $(warning Warning: Statically building libbpf not possible as zlib is missing)
> +          $(warning Warning: Statically building libbpf not possible as zlib is missing, build with NO_LIBBPF=1 to silence)
>            NO_LIBBPF := 1
>          else
>            # Libbpf will be built as a static library from tools/lib/bpf.
> @@ -619,7 +619,7 @@ endif # NO_LIBELF
>  
>  ifndef NO_SDT
>    ifneq ($(feature-sdt), 1)
> -    $(warning No sys/sdt.h found, no SDT events are defined, please install systemtap-sdt-devel or systemtap-sdt-dev)
> +    $(warning No sys/sdt.h found, no SDT events are defined, please install systemtap-sdt-devel or systemtap-sdt-dev, or build with NO_SDT=1)
>      NO_SDT := 1;
>    else
>      CFLAGS += -DHAVE_SDT_EVENT
> @@ -642,7 +642,7 @@ endif
>  
>  ifndef NO_LIBBPF
>    ifneq ($(feature-bpf), 1)
> -    $(warning BPF API too old. Please install recent kernel headers. BPF support in 'perf record' is disabled.)
> +    $(warning BPF API too old. Please install recent kernel headers or build with NO_LIBBPF=1. BPF support in 'perf record' is disabled.)
>      NO_LIBBPF := 1
>    endif
>  endif
> @@ -660,16 +660,16 @@ endif
>  
>  ifeq ($(BUILD_BPF_SKEL),1)
>    ifeq ($(filter -DHAVE_LIBELF_SUPPORT, $(CFLAGS)),)
> -    $(warning Warning: Disabled BPF skeletons as libelf is required by bpftool)
> +    $(warning Warning: Disabled BPF skeletons as libelf is required by bpftool, build with BUILD_BPF_SKEL=0 to silence)
>      BUILD_BPF_SKEL := 0
>    else ifeq ($(filter -DHAVE_ZLIB_SUPPORT, $(CFLAGS)),)
> -    $(warning Warning: Disabled BPF skeletons as zlib is required by bpftool)
> +    $(warning Warning: Disabled BPF skeletons as zlib is required by bpftool, build with BUILD_BPF_SKEL=0 to silence)
>      BUILD_BPF_SKEL := 0
>    else ifeq ($(filter -DHAVE_LIBBPF_SUPPORT, $(CFLAGS)),)
> -    $(warning Warning: Disabled BPF skeletons as libbpf is required)
> +    $(warning Warning: Disabled BPF skeletons as libbpf is required, build with BUILD_BPF_SKEL=0 to silence)
>      BUILD_BPF_SKEL := 0
>    else ifeq ($(filter -DHAVE_LIBOPENSSL_SUPPORT, $(CFLAGS)),)
> -    $(warning Warning: Disabled BPF skeletons as libopenssl is required)
> +    $(warning Warning: Disabled BPF skeletons as libopenssl is required, build with BUILD_BPF_SKEL=0 to silence)
>      BUILD_BPF_SKEL := 0
>    endif
>    ifeq ($(BUILD_BPF_SKEL),1)
> @@ -730,15 +730,15 @@ ifeq ($(BUILD_BPF_SKEL),1)
>        CFLAGS += -DHAVE_BPF_SKEL
>      else
>        ifeq ($(call get-executable,$(CLANG))$(call get-executable,$(BPF_GCC)),)
> -        $(warning Warning: Disabled BPF skeletons as clang ($(CLANG)) and bpf-gcc ($(BPF_GCC)) are missing)
> +        $(warning Warning: Disabled BPF skeletons as clang ($(CLANG)) and bpf-gcc ($(BPF_GCC)) are missing, build with BUILD_BPF_SKEL=0 to silence)
>        else ifneq ($(call get-executable,$(CLANG)),)
>          ifeq ($(call version-lt3,$(CLANG_VERSION),12.0.1),1)
> -          $(warning Warning: Disabled BPF skeletons as reliable BTF generation needs at least $(CLANG) version 12.0.1)
> +          $(warning Warning: Disabled BPF skeletons as reliable BTF generation needs at least $(CLANG) version 12.0.1, build with BUILD_BPF_SKEL=0 to silence)
>          else
> -          $(warning Warning: Disabled BPF skeletons as clang is too old)
> +          $(warning Warning: Disabled BPF skeletons as clang is too old, build with BUILD_BPF_SKEL=0 to silence)
>          endif
>        else
> -        $(warning Warning: Disabled BPF skeletons as bpf-gcc ($(BPF_GCC)) needs at least version 14.0.0)
> +        $(warning Warning: Disabled BPF skeletons as bpf-gcc ($(BPF_GCC)) needs at least version 14.0.0, build with BUILD_BPF_SKEL=0 to silence)
>        endif
>        BUILD_BPF_SKEL := 0
>      endif
> @@ -831,7 +831,7 @@ endif
>  
>  ifndef NO_SLANG
>    ifneq ($(feature-libslang), 1)
> -    $(warning slang not found, disables TUI support. Please install slang-devel, libslang-dev or libslang2-dev)
> +    $(warning slang not found, disables TUI support. Please install slang-devel, libslang-dev or libslang2-dev, or build with NO_SLANG=1)
>      NO_SLANG := 1
>    endif
>    ifndef NO_SLANG
> @@ -888,16 +888,16 @@ ifdef NO_PYTHON_MODULE
>  else
>  
>    ifndef PYTHON
> -    $(call disable-python,No python interpreter was found: disables Python support - please install python-devel/python-dev)
> +    $(call disable-python,No python interpreter was found: disables Python support - please install python-devel/python-dev or build with NO_PYTHON_MODULE=1)
>    else
>      PYTHON_WORD := $(call shell-wordify,$(PYTHON))
>  
>      ifndef PYTHON_CONFIG
> -      $(call disable-python,No 'python-config' tool was found: disables Python support - please install python-devel/python-dev)
> +      $(call disable-python,No 'python-config' tool was found: disables Python support - please install python-devel/python-dev or build with NO_PYTHON_MODULE=1)
>      else
>  
>        ifneq ($(feature-python-module), 1)
> -        $(call disable-python,No 'Python.h' was found: disables Python support - please install python-devel/python-dev)
> +        $(call disable-python,No 'Python.h' was found: disables Python support - please install python-devel/python-dev or build with NO_PYTHON_MODULE=1)
>        else
>           # The binding is built even when jevents generation is turned off
>           # with NO_JEVENTS=1, which skips the check in that block below, so
> @@ -916,7 +916,7 @@ else
>             endif
>             LANG_BINDINGS += $(obj-perf)python/perf$(PYTHON_EXTENSION_SUFFIX)
>  	 else
> -           $(warning Missing python setuptools, the python binding won't be built, please install python3-setuptools or equivalent)
> +           $(warning Missing python setuptools, the python binding won't be built, please install python3-setuptools or equivalent, or build with NO_PYTHON_MODULE=1)
>           endif
>           ifeq ($(filter -fPIC,$(CFLAGS)),)
>             # Building a shared library requires position independent code.
> @@ -998,7 +998,7 @@ ifndef NO_LIBLLVM
>      EXTLIBS += -lstdc++
>      $(call detected,CONFIG_LIBLLVM)
>    else
> -    $(warning No libllvm 13+ found, slower source file resolution, please install llvm-devel/llvm-dev)
> +    $(warning No libllvm 13+ found, slower source file resolution, please install llvm-devel/llvm-dev or build with NO_LIBLLVM=1)
>      NO_LIBLLVM := 1
>    endif
>  endif
> @@ -1031,7 +1031,7 @@ ifndef NO_LZMA
>      EXTLIBS += -llzma
>      $(call detected,CONFIG_LZMA)
>    else
> -    $(warning No liblzma found, disables xz kernel module decompression, please install xz-devel/liblzma-dev)
> +    $(warning No liblzma found, disables xz kernel module decompression, please install xz-devel/liblzma-dev or build with NO_LZMA=1)
>      NO_LZMA := 1
>    endif
>  endif
> @@ -1044,7 +1044,7 @@ ifndef NO_LIBZSTD
>      EXTLIBS += -lzstd
>      $(call detected,CONFIG_ZSTD)
>    else
> -    $(warning No libzstd found, disables trace compression, please install libzstd-dev[el] and/or set LIBZSTD_DIR)
> +    $(warning No libzstd found, disables trace compression, please install libzstd-dev[el] and/or set LIBZSTD_DIR, or build with NO_LIBZSTD=1)
>      NO_LIBZSTD := 1
>    endif
>  endif
> @@ -1057,11 +1057,11 @@ endif
>  
>  ifndef NO_LIBNUMA
>    ifeq ($(feature-libnuma), 0)
> -    $(warning No numa.h found, disables 'perf bench numa mem' benchmark, please install numactl-devel/libnuma-devel/libnuma-dev)
> +    $(warning No numa.h found, disables 'perf bench numa mem' benchmark, please install numactl-devel/libnuma-devel/libnuma-dev or build with NO_LIBNUMA=1)
>      NO_LIBNUMA := 1
>    else
>      ifeq ($(feature-numa_num_possible_cpus), 0)
> -      $(warning Old numa library found, disables 'perf bench numa mem' benchmark, please install numactl-devel/libnuma-devel/libnuma-dev >= 2.0.8)
> +      $(warning Old numa library found, disables 'perf bench numa mem' benchmark, please install numactl-devel/libnuma-devel/libnuma-dev >= 2.0.8 or build with NO_LIBNUMA=1)
>        NO_LIBNUMA := 1
>      else
>        CFLAGS += -DHAVE_LIBNUMA_SUPPORT
> @@ -1104,7 +1104,7 @@ ifndef NO_BABELTRACE2
>      EXTLIBS += $(shell $(PKG_CONFIG) --libs-only-l babeltrace2-ctf-writer)
>      $(call detected,CONFIG_BABELTRACE2_CTF_WRITER)
>    else
> -    $(warning No babeltrace2 found, disables 'perf data' CTF format support, please install libbabeltrace2-dev[el])
> +    $(warning No babeltrace2 found, disables 'perf data' CTF format support, please install libbabeltrace2-dev[el] or build with NO_BABELTRACE2=1)
>    endif
>  endif
>  
> @@ -1120,7 +1120,7 @@ ifndef NO_CAPSTONE
>      endif
>      $(call detected,CONFIG_LIBCAPSTONE)
>    else
> -    msg := $(warning No libcapstone found, disables disasm engine support for 'perf script', please install libcapstone-dev/capstone-devel);
> +    msg := $(warning No libcapstone found, disables disasm engine support for 'perf script', please install libcapstone-dev/capstone-devel or build with NO_CAPSTONE=1);
>    endif
>  endif
>  
> @@ -1138,7 +1138,7 @@ ifndef NO_JVMTI
>      endif
>    endif
>    ifndef JDIR
> -    $(warning No alternatives command found, you need to set JDIR= to point to the root of your Java directory)
> +    $(warning No alternatives command found, you need to set JDIR= to point to the root of your Java directory or build with NO_JVMTI=1)
>      NO_JVMTI := 1
>    endif
>  endif
> @@ -1156,7 +1156,7 @@ ifndef NO_JVMTI
>        endif
>      endif # NO_JVMTI_CMLR
>    else
> -    $(warning No openjdk development package found, please install JDK package, e.g. openjdk-8-jdk, java-latest-openjdk-devel)
> +    $(warning No openjdk development package found, please install JDK package, e.g. openjdk-8-jdk, java-latest-openjdk-devel, or build with NO_JVMTI=1)
>      NO_JVMTI := 1
>    endif
>  endif
> @@ -1169,7 +1169,7 @@ ifndef NO_LIBPFM4
>      ASCIIDOC_EXTRA = -aHAVE_LIBPFM=1
>      $(call detected,CONFIG_LIBPFM4)
>    else
> -    $(warning libpfm4 not found, disables libpfm4 support. Please install libpfm-devel or libpfm4-dev)
> +    $(warning libpfm4 not found, disables libpfm4 support. Please install libpfm-devel or libpfm4-dev, or build with NO_LIBPFM4=1)
>    endif
>  endif
>  
> @@ -1194,7 +1194,7 @@ endif
>  ifndef NO_RUST
>    $(call feature_check,rust)
>    ifneq ($(feature-rust), 1)
> -    $(warning Rust is not found. Test workloads with rust are disabled.)
> +    $(warning Rust is not found. Test workloads with rust are disabled. Please install rustc or build with NO_RUST=1.)
>      NO_RUST := 1
>    else
>      NO_RUST := 0
> @@ -1215,7 +1215,7 @@ ifndef NO_RUST
>      RUST_TARGET_FLAGS_x86_64	:= x86_64-unknown-linux-gnu
>  
>      ifeq ($(RUST_TARGET_FLAGS_$(ARCH)),)
> -      $(error Unknown rust cross compilation architecture $(ARCH))
> +      $(error Unknown rust cross compilation architecture $(ARCH), build with NO_RUST=1 to disable)
>      endif
>  
>      RUST_FLAGS += --target=$(RUST_TARGET_FLAGS_$(ARCH))
> diff --git a/tools/perf/Makefile.perf b/tools/perf/Makefile.perf
> index 977c937f3086..46cb5b82116d 100644
> --- a/tools/perf/Makefile.perf
> +++ b/tools/perf/Makefile.perf
> @@ -57,7 +57,7 @@ include ../scripts/utilities.mak
>  #
>  # Define NO_LIBELF if you do not want libelf dependency (e.g. cross-builds)
>  #
> -# Define LIBUNWIND if you do not want libunwind dependency for dwarf
> +# Define LIBUNWIND=1 if you want libunwind dependency for dwarf
>  # backtrace post unwind.
>  #
>  # Define NO_BACKTRACE if you do not want stack backtrace debug feature
> @@ -132,6 +132,12 @@ include ../scripts/utilities.mak
>  # Define NO_MYPY if you do not want to run mypy during build
>  #
>  # Define NO_PYLINT if you do not want to run pylint during build
> +#
> +# Define NO_JEVENTS=1 if you do not want to generate pmu-events from json files.
> +#
> +# Define NO_LIBLLVM if you do not want libLLVM support.
> +#
> +# Define NO_RUST if you do not want Rust test workloads.
>  
>  # As per kernel Makefile, avoid funny character set dependencies
>  unexport LC_ALL
> @@ -315,7 +321,7 @@ ifneq ($(force_fixdep),1)
>    ifneq ($(PYLINT),)
>      ifneq ($(shell $(PYLINT) --version 2>/dev/null | \
>            awk '/^pylint / { split($$2, v, "."); print (v[1]+0 > 2 || (v[1]+0 == 2 && v[2]+0 >= 16)) }'), 1)
> -      $(warning Warning: pylint version is older than 2.16.0, skipping pylint checks.)
> +      $(warning Warning: pylint version is older than 2.16.0, skipping pylint checks. Build with NO_PYLINT=1 to silence.)
>        override PYLINT :=
>      else
>        override PYLINT := PYTHONPATH=$(srctree)/tools/perf/python:$(srctree)/tools/perf/pmu-events \
> -- 
> 2.56.1.911.g883d8bcb20-goog
> 
