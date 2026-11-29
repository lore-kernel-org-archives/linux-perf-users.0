Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795995734;
	b=YIoNgK4HYaBjW/9gKZASG3pKDt5ymBXnfGzm3JqFhBTRvYZehrTvN8RSEgb/JC2af6sd
	 rf5NBtQD52OT4+YSJCBnIeVtcHnMtWHn09VMaWFmrsEl8OGd1icFJWdAMsWMxEprp5pi3
	 oXVQRI1oCGtpgYOemTPo6E1MgXTID5+Eui5qmRKNGnZn3MsHFBb/Bp/WBfN9KIiwhKY5O
	 rjbB4Vg0sfgVProaj6lBCHFT8BgejeUVJeU5Hyz77hvZyRaoR2fzMhzx+GJTWDwBR8zPh
	 oF1AZSEfc47VzPUai8GnAKWGzCi4peMCATvssWIBNmMwWJJ8rebZTlY+Ke8gJYYdVuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795995734;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=3Y3Z6in5KSFbET9RFnAPcuyZmC86SbqccwEeykFjSck=;
	b=4SC2uJxKZE85ebpG7TfvgyO3n7/eUAEegL122VTkmw2LRUgbz7PB7nelBPToT8C3OUOx
	 Ds0iuKvJ5nTFiirUDrfsZY+RQSxYLwpTvOoS6IRKUW4UG+2lx+hCJUX/g3kX90PTJl5MK
	 JD8mL5/siIl/yvZrSYnGhUdjLVhNLYiqHok9RSNsPIQiuzPc/R/HOXRoRIDXscPgQzCap
	 DLhyaRtrVUoPYmzzAggcyLtsIXzrUwpaV5YWwcBj+erfYYg78wfJqP8eAl9QpVNUjpJSl
	 4dmJkOxCSV+VeZrpoZTgaudY6sDxvj6Q/d5WBfZJgN744HNpt5zLigkY2Z4lxnt6bBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQZc9K5i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D96B1606A685;
	Sun, 29 Nov 2026 23:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQZc9K5i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 064FD1F00939;
	Sun, 29 Nov 2026 23:42:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795995734;
	bh=3Y3Z6in5KSFbET9RFnAPcuyZmC86SbqccwEeykFjSck=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=CQZc9K5iA9kNIZj+hVUfQlgcL1j+vfgsHQjmcfrU3VUo1kVjcW1VZi9EMdoTY9Han
	 0S8bbVrjzdKbFjGOE69fPgK24TPxGJ/ttasZsD78Pm7b+b+OELDEN4w/cxcp6ijrpl
	 468nCfsh0eqtq1HjJW9t/N7UYorbZMJKag4DXsbqwJmWvA6qkqW1kJXw1zqWHHz1mZ
	 lRJwARt/aQAL7P229IXXGkzAFRfM9oTXQeCEqNJQpfwl+kKMdnpo8M3+weDYA00Wjw
	 cXMhCnh2z4gnfg0I0R+f9NSxd/9NqWn9PSm6N/ZmFbG0XRva0K1MfyYHdPCIHhsdH+
	 FGgbbkrJqG6EA==
From: Namhyung Kim <namhyung@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, Dmitry Safonov <0x7f454c46@gmail.com>
Cc: Arnaldo Carvalho de Melo <acme@redhat.com>, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Dmitry Safonov <0x7f454c46@gmail.com>
In-Reply-To: <20261126-perf-string-h-v1-1-8f5c39ff30f0@arista.com>
References: <20261126-perf-string-h-v1-1-8f5c39ff30f0@arista.com>
Subject: Re: [PATCH] perf/build: Include linux/string.h by jitdump.c for
 strlcpy()
Message-Id: <179599573173.1941110.9121196765818347825.b4-ty@b4>
Date: Sun, 29 Nov 2026 15:42:11 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Thu, 26 Nov 2026 06:08:35 +0000, Dmitry Safonov wrote:
> jit_open() now calls strlcpy(), but jitdump.c only includes the libc
> <string.h>. With glibc older than 2.38, that header does not declare
> strlcpy(), causing the build to fail:
> 
> util/jitdump.c:246:17: error: implicit declaration of function 'strlcpy'; did you mean 'strncpy'? [-Wimplicit-function-declaration]
>   246 |                 strlcpy(jd->dir, dname, sizeof(jd->dir));
>       |                 ^~~~~~~
>       |                 strncpy
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


