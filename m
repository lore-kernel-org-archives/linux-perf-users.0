Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797738324;
	b=dpyf3agnvEFCAzhk2/YGyCqAjlNhZy01QmqDQ9yba8OkcLfwEBj6SYqC++AxCWKCjLT6
	 NowBgP+zwyxuS8zig21SpGl21dSlKFCts3kGiqQFrk71uagnhZkIJYXhrLefQLqRNkJlT
	 x7S57h7NfejJg3iToaTe3FvVHVcv1Y/ddtMjH4eSxt2kza+iTs/sJTtF0xfrizaXa42yb
	 5FOMS7JypXEmeKr0bbq5nCzTFfslxH1rDo9HVxX+W+4BUylMFqN7qCokYaSBp9JDhgQ3q
	 hhN44/GryPQFcrjP8zdvFsG5qAjTr8zaSKFhZZ3eZbDJUh9SSOQPcW02Jqwqw1QypMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797738324;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t3OGm1Ps3ZH5eD5FpT1XxV6tErEHqW8v4IWTcBpE/bo=;
	b=Xkk25CjttTi0hL2DEc+fjNkJtin792dGB3Sk2UdnIPA35Vz/IMFXxdrOnI+27C+McWvX
	 m+SVNtYUM3NTIXs3/JAPjzLYLz2Y9SSouuKHCAV2197DH3uw4Sljvu1QJsgcl1byGMHmA
	 eYkQ2CfzM3Xh9OL0ULYn9ofYZfqv2H3yOwIhkV/751lPU0eZb3WLTI3Ke+vGe9HPvk3rK
	 nmDu2UujSR6TCJN/VZ3hg7/XlsK6KSUcIwjsi4LAyydtMd6mFRSzhya0OZDkICYKUS3He
	 bS9eeJ8vgZNqy7puPy2WgeTVlCVWIW5yWZ4kGTKmq6mZI1DPBvsdFs4gOr3tcl3XngA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdT37243;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C14606A31A
	for <linux-perf-users@vger.kernel.org>; Sun, 20 Dec 2026 03:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdT37243
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C32E1F000DA;
	Sun, 20 Dec 2026 03:45:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797738323;
	bh=t3OGm1Ps3ZH5eD5FpT1XxV6tErEHqW8v4IWTcBpE/bo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UdT372433RxS2uVyHNpxnfBM3cjPHXxp0lRIRh8tzVbp5B0ctjK+wtwMHmTpX3dqK
	 jIbSD1FgAO4VE4L82TyecXr117+z/iFCD+XLgWRYNeHEyCJFruzvijXHj7Gjm0AWz3
	 CMfwwwEEUknQeRo6ZCFKrTq2Xq1XvOjmKytHkpRUaEvDoswf0Sclwjico1Sf9IgvOm
	 /88CDiXHPmcg6x12T0SlEBEtvZcKT65NSndOURP5bqE5/VGAceOjzclcTIQ2cF8KLz
	 tkWN3oZOQ+o6xhNIfFfKRNQWAv+9awv/+FhzDfZpYOMs5J6chwN8K+FMBz3agiuD9N
	 06ceF8Y0e+9/w==
Message-ID: <sashiko-outbox-280087@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] perf test: Add unit test for pprof protobuf wire
 writer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alireza Haghdoost" <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261219-perf-data-pprof-v1-2-c5c33b07f64d@uber.com>
References: <20261219-perf-data-pprof-v1-0-c5c33b07f64d@uber.com>
 <20261219-perf-data-pprof-v1-2-c5c33b07f64d@uber.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 03:45:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf test: missing explicit stdint.h and stdbool.h includes in
  pprof-proto.c
--

commit f8e043039c62a17ebe6e53b6d11763b4c2b52881
Author: Alireza Haghdoost <haghdoost@uber.com>

perf test: Add unit test for pprof protobuf wire writer

This commit adds the pprof_proto unit test suite in tools/perf/tests/ to
verify varint and negative int64 encoding, proto3 scalar defaults, string
table and packed repeated fields, submessage framing, and gzip round-trip
output.

> diff --git a/tools/perf/tests/pprof-proto.c b/tools/perf/tests/pprof-prot=
o.c
> new file mode 100644
> index 0000000000000..e474c4ed808cf
> --- /dev/null
> +++ b/tools/perf/tests/pprof-proto.c
> @@ -0,0 +1,216 @@
> +// SPDX-License-Identifier: GPL-2.0
> +#include <linux/kernel.h>
> +#include <stdio.h>
> +#include <stdlib.h>
> +#include <string.h>
> +#include <unistd.h>
> +#ifdef HAVE_ZLIB_SUPPORT
> +#include <zlib.h>
> +#endif
> +
> +#include "tests.h"
> +#include "util/pprof-proto.h"

[Severity: Low]
Should this file also include <stdint.h> and <stdbool.h> explicitly?
test__varint_and_scalars() uses UINT64_MAX and test__submsg_and_gzip()
passes true to pprof_gz_open(), so right now it only compiles because
those headers are pulled in transitively.  Explicit includes keep perf
builds from breaking on header changes across glibc and musl.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-perf-data-=
pprof-v1-0-c5c33b07f64d@uber.com?part=3D2
