Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797738044;
	b=3empUBFQVwm6ifaGu1FBHVJA4GyYMWFIaS7WSFP6WdiLVcN0F0o1uCxhOz+OISpHdFzQ
	 C+xj8/xwyJbzYOnI8fcS2CoxNo6u0vH6WF3jhKbw0QfA5Ib9O3HU2qRCkDAi0yfL7gw+j
	 MMxF6YU/w55/C23khyPxpQbBATFNQ3qDO/mSz4ZumBpGSZEfFHR4YwVeg0paThYBtNFpM
	 AI/HFOZfHpGr749iYd2wndb4wzUzj+j29+v+Co1B4am7I/fs7WlWqkc20tVmSG0QwuR8I
	 9VHViZ9SeCxshVTmUpUr48SehpMTvtnqXdYIajK2K7lI3A6vRAUaX8YYMWdOLV/YRiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797738044;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=FO9yoybAN4I/1g4eJFQVcZPMF2/D6p4WPcpV93SW5Qw=;
	b=AryODjtmf/8FElCb7Jg0mFt/jVu7r4QciurwjpDB0TLETpot7P8O1gBh5crW1my2dAmh
	 yUCLNriFZ0oc23Uq7oDrbFFIauvCLgdMNn3rmi1cZv7IsXbbKM7tvNxi+jhAGkBERppGp
	 8ZqzuHSPVs6wrUFoOVArd2icx4Y1uCQuzYXa0DLW7tnX7a2TVjUMBpclhjkD94AFM+mJk
	 gp69WUHaEMsBEbwrmzQw7EfdlH7+/36kavNCz/jwRIisvh/zdWEInjxrzj0FxIcIinLgI
	 8SNmdyPmj1BSuSKkFyVkBypqRY/biOxyqdWkbcFJ9TmKsc5g7gwEDPNDWFRQdOP6FQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+YuPXvf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22CB8606A31A;
	Sun, 20 Dec 2026 03:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+YuPXvf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797738043;
	b=edwdnmZxScZKS3f4cDijtSP6WfZW675NPkoUZjs/WUK4BJK7FLFBaR+BZl8gnWYsYH0u
	 EJ/HWCvzTvQUtuG4wviAS7jj+MByE8yC3SZMOgENwmyvLvreZZWn46o1V2Mvd6i2OlKqU
	 dgEPSq0DAKSPPmQqieER+dkSbJ0yvA3W2ZbwN5SE3d3WiAUF9Ub85gjpCsTHaIXyf3Xq/
	 AGasyrAJpCSHd0sjXKBNk4uzfph6sWkCJvA8e5w0CeZ0/XFx+lnGHnnD5CPAbGJC4C/AW
	 5OUsAebrRU3dpd1tdsO8s6F0C9XL0Dt6PdNYQbso3MDGUVntuoP2Lq9BqKyoxrc6Ssw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797738043;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=FO9yoybAN4I/1g4eJFQVcZPMF2/D6p4WPcpV93SW5Qw=;
	b=GbxP/eWD1AgK0sgIllQEsDNofTtLRY5d7Irvw9bL+tdb3qk20fC2PPj0/x0xjrIRpb9m
	 q3jQMb1bcgKFnzhv231OH19xVKePigJX8SA1W8rt9UTCK2aU+ZX4naeQA+gNlPqhb+vqG
	 sKy5My7eZSxm4Xjhg/GkantLPg32bpEPyNbUIFX5xz+LcB/SoFldPTJ/j3wyzHSSPnF42
	 sy2JmvvDKDmwbuPLvpXGEs71aJCF82cgIMz+W3xP2gMZjYzFK0hu35DKviktJumvzJ94B
	 Oag2gl4Zx95P37QlYMkMQjd/8igMe52exX1HttW9Kl+C6MH3IIESZv9K8ZUKk71kiow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 16F911F000D9;
	Sun, 20 Dec 2026 03:40:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797738043;
	bh=FO9yoybAN4I/1g4eJFQVcZPMF2/D6p4WPcpV93SW5Qw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Z+YuPXvfhhBSW0/nPOhk/uQBs+S/kztXaRlcdy95dD5eru52dv3PUMdPUQTyRQizb
	 Uckdg/SNo3oTM7H+UltdfFAhGWZxXV2FK2eAzH5/cGi26s6YsEaS0zR9LKSgnA+hdM
	 9qD6FAQl+TSLlkP8Wx1fMpZfVbpDsB8RlmpKH8yBkMFguzrB8h89OQkiui5lcHFl8J
	 JyXtIhqlgaanGwISoLIxoU/ehT96gUfCFvJ+2wbdupm0I+fPUq9OO7X0TTpkPktgeF
	 Uzt+2cdCDdyrXNRi116oyMNR9uVksYQ9sb1kXPGRcBIC/rKYfigncDfasDQMUR2K7Y
	 rQcop00fMr5QA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6C7DA55AC8;
	Sun, 20 Dec 2026 03:40:42 +0000 (UTC)
From: Alireza Haghdoost via B4 Relay <devnull+haghdoost.uber.com@kernel.org>
Subject: [PATCH 0/5] perf data: Add --to-pprof conversion support
Date: Sat, 19 Dec 2026 19:36:09 -0800
Message-Id: <20261219-perf-data-pprof-v1-0-c5c33b07f64d@uber.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ6DMAxA0asgz7VEglwEV6k6pIlTzACRA6gS4
 u6EMr7h/x0yq3CGvtpBeZMs81RgHhX4wU1fRgnFYGv7NNZ0mFgjBrc4TEnniI0LRJ6oJUtQqqQ
 c5fc/vt638/oZ2S/XBo7jBJ+D1lpzAAAA
X-Change-ID: 20261219-perf-data-pprof-3ad55c557525
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alireza Haghdoost <haghdoost@uber.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3740; i=haghdoost@uber.com;
 h=from:subject:message-id;
 bh=HcTU1xglRXBBGZ3bf/jxn4Fvo9HMOxWvRj1DUfLgCRU=;
 b=owEBiQJ2/ZANAwAIAVNlBDxl2ALYAcsmYgBrJ042XYRW4XFB9dNdUgi8rCErPvYViMyG6rDY3
 SxJkdtTtG2JAk8EAAEIADkWIQS5+sFL3gX/8PrA0S1TZQQ8ZdgC2AUCaydONhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDMACgkQU2UEPGXYAtgCcg//SxchfAuChK794ssyPu5qxvP2DLqoEGe
 NgjjrRfINOsogWLz31IRwdmU2KlvaVcHssukOt+z/bhAdvl/nIuTF9SrpGBaQSNg8UuHhM9ZSPb
 Q3TktwVLzGm5JM+YKHtS4EBBrQvWxIxlPFjoE0xjEEIlfpfnJUkEKizThfPpwyy2pSm6GDkAL+9
 edEcC0VR3SNn4Fw0M+knyMATYSTLM/QhvNVI2BXypmecUyXkW7zqOjYWShDjnrAagCWO/0AEY1Z
 a8MI0oCz0N63un2scN9opImRCqLJSAvbDBgM6dg9IYswGOzY6XDGCzUvfgggSsg8jFdr6wqQxzV
 CfB1KIi89SngjKdybBSDv4AFpDX89gtIpD7I/m8f/E71fRa0uj9qErzXIJEWS3eN9mgA9YovAJD
 1fI3hXQZ/1PJltIO00pAZro0iQ9d2DQrCwjKAwdBd/oJRvAe9o0o8t/qOXN0RU7gbS/R1gTjuiZ
 ZUMOSCLYR3g6L09G3J5tqN/TrtVsqygr8U9Cxlp2aE9V47X+/CH1gcM5oArF4F+ih0ZvOkLeOIK
 xySYvjK2P5x30i8IbCzY5CLFw/MZuyGAs/ELKOgtEZ9irpt2reO9dRE7QQHFTW1uVcpVLdEGJOO
 aHPWGj4rYkA6lKNiLNicG7wz6xNPdDEGr782eVrcJ9fAaimAw9Xk=
X-Developer-Key: i=haghdoost@uber.com; a=openpgp;
 fpr=B9FAC14BDE05FFF0FAC0D12D5365043C65D802D8
X-Endpoint-Received: by B4 Relay for haghdoost@uber.com/default with
 auth_id=764
X-Original-From: Alireza Haghdoost <haghdoost@uber.com>
Reply-To: haghdoost@uber.com

This series adds --to-pprof to perf data convert, producing compact,
compressed symbolized profiles without emitting or parsing text. It
uses the standard pprof format and perf's existing zlib support, with
no new external library dependencies.

Motivation
----------
Moving a profile to another machine or sharing it with someone else
usually means choosing between two extremes:

  - Binary, unsymbolized data: perf.data, including perf record -z,
    stores samples compactly but needs the sampled binaries for
    symbolization elsewhere. perf archive can package those binaries,
    but they can add hundreds of MiB to over a GiB for large C++ apps.

  - Symbolized text: perf script and perf report --stdio resolve
    symbols where the binaries are available, but repeat full symbol
    names in verbose output. Deep or template-heavy C++ call stacks can
    expand to tens of MiB, and downstream text parsing costs CPU,
    memory and maintenance effort.

The missing middle is compact, compressed, binary symbolized output.
With --to-pprof, perf data convert resolves available symbols,
deduplicates strings and stacks, and compresses the result with zlib.
Downstream pipelines need neither text parsing nor the sampled binaries
to use the resolved symbols. Choosing the standard pprof format also
lets existing tools consume the output directly.

Results
-------
For a 60-second multi-process capture with 45,073 samples, perf script
produced 51.2 MiB of text in 25.65 seconds and perf archive produced
an 873.7 MiB uncompressed bundle. The pprof output was 768.0 KiB,
cutting conversion time to 2.28 seconds (68x smaller and 11x faster
than default perf script).

On the same capture, --lazy-load-symbols further reduced conversion
time to 2.08 seconds and peak memory from 332.2 MiB to 182.0 MiB, with
identical pprof output. The sample and period totals matched perf
report --stdio.

Usage
-----
  perf data convert -i perf.data --to-pprof=profile.pb.gz
  perf record -F 99 -g -o - -- ./workload | \
      perf data convert -i - --to-pprof=- > profile.pb.gz
  go tool pprof -top profile.pb.gz

Builds were checked with GCC, Clang and NO_ZLIB=1, all with WERROR=1.
The series was also verified with ASan and UBSan, and checkpatch
reported no errors or code warnings across the series.

Signed-off-by: Alireza Haghdoost <haghdoost@uber.com>
---
Alireza Haghdoost (5):
      perf util: Add minimal protobuf wire writer for pprof
      perf test: Add unit test for pprof protobuf wire writer
      perf data: Add --to-pprof conversion support
      perf data: Add --lazy-load-symbols option to perf data convert
      perf test: Add shell test for perf data convert --to-pprof

 tools/perf/Documentation/perf-data.txt             |  13 +
 tools/perf/builtin-data.c                          |  27 +-
 tools/perf/tests/Build                             |   1 +
 tools/perf/tests/builtin-test.c                    |   1 +
 tools/perf/tests/pprof-proto.c                     | 216 +++++
 .../tests/shell/test_perf_data_converter_pprof.sh  | 124 +++
 tools/perf/tests/tests.h                           |   1 +
 tools/perf/util/Build                              |   2 +
 tools/perf/util/data-convert-pprof.c               | 875 +++++++++++++++++++++
 tools/perf/util/data-convert.h                     |   5 +
 tools/perf/util/pprof-proto.c                      | 229 ++++++
 tools/perf/util/pprof-proto.h                      |  41 +
 12 files changed, 1531 insertions(+), 4 deletions(-)
---
base-commit: fa2e9e0dc1aa2df3815889cea0307bf73abc50a7
change-id: 20261219-perf-data-pprof-3ad55c557525

Best regards,
--  
Alireza Haghdoost <haghdoost@uber.com>


