Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409447;
	b=Sfr3w4r96I3hehiW+53C4TKVJRZ6EMSzMi+r+3fQ3GmAWzgECD51KiUofZqD4PlXn6zt
	 Ua3jqXKU4ei38OEuAnKx6veuFZv8TnjhBpAw/OGO2pjneZJsahEkoa5MqlKVDPUpU+oE1
	 e9Pxjc4B2UwxNJSngJNOE7aQ1kvNA1cMVuRlV9PX6wOAbTy8oaCc7x6ioxQSzbvtdhItv
	 XjcLEarQ2reRXQqleNhyO9smS2myXP6s/9KykvFr587Nj7xGvZpFzUEku91htIVZURM42
	 LRmOLQ85ayV+cM+vXdt8I2MmPzeu9Y/tytTZGBwaYmouHXEp13c29GFVJlLiFqpQ7Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409447;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=IhD944M3twqBtRna53yRUU5CjyzQFqOjxWZAwL/sjZA=;
	b=1b4SzX+BR7EaV7d5aRDQWyT2I/zoCVef7APbJX7qW9zHgFGLxu2W1dWvEQvm8+Q5uSNW
	 qUXBTafVfp8rpVQ3IXMcWESoBzSDeTwqZ1WYPh4rBgD+LiwgMAxkYmPZj2SD7BOV15w6r
	 mTq3dBeEVfTYIYfrxUgLkc4wPW0TLjj84+fXFEJHm3e0oslp4J4GczlBOtCNC4Z6xfajG
	 knziq/s+xW3ovd24FrqWwBOHRahFEZB0PEERLpgJ6Yry3Qqrnl4F5mdusw74gIzJuXuZ1
	 SJ0rxRMFojJgDVgbc0uIqXPg6oCKRhuEmrKSqKZohJ06B6JY+ylYYoEmdPonRYc3lXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=JeKUoQOc;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54ADA606A32D
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 18:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54ADA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=JeKUoQOc
DKIM2-Signature:  i=1; m=1; t=1796409444;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LXBlcmYtdXNlcnNAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:oIjgi78no9ROKNtyK9IQI8itkdwx
   IsaG1LM/OIJZjq/buYAmithv/Afn/nxXGC6aLeIK7HLvho4UV3go9P4eUEYDlRfJ/af9oYXRG2r
   U5yYqlo480zaSf2plz9YP92c5JmyN774W+jX/SlwkZYqrk94JPUSM6oAGB8sbLeav5uB9iDQrPz
   TGDDH+SLsF/xWU+stGosDCWfk0dntrxsbsuWYHSTDQs+EWCdF+bSKP64n6qOr1N6FBO/v2tO459
   lzpVE5WnlXAZ6dxNJX1YDWyfoNEnGbrn3vTSBe4wBjUUeugaxM4HcmiH9Sdq6Dt5mIwDWB4zU3Q
   qweNtlGexM3Lkg==;
Message-Instance:  m=1;
 h=sha256:
   3a2xUbLYhnqsS7/31PTBc9j9wjOjYdzhdq+xpLlFh+4=:
   bxZAKmgGcOizvuLBivyMBoAPks2XyDPu21MIc4Zq+kM=,
  sha512:
   Khkca9QPkTncXpmUKTnSe6uHwLMupFmQR9G2FNCKABnDlyBICTPK1WOv8dCqN/NPVslxRPCjwah+4FRcs4zpkA==:
   sspmV+1qrYIT1flca8aW6YcY+tmvS0v5HYj4L3/1iqpOVo6L1hFsIKt7qvdmkqO8YpanHVPhSsCevUIWDU5SpQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796409425; x=1797014225; i=deller@gmx.de;
	bh=IhD944M3twqBtRna53yRUU5CjyzQFqOjxWZAwL/sjZA=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=JeKUoQOcWEf8xXxLCKXJLrOBylCD0byYx3UtVZE6pCQ8tchPeyIjY+XrBflkXDLU
	 rvu+ezmL2rHvoNn0SIcEtKlQOOzKqhqzjw1e14T56CDYWhjRBOLQvMoKJn08ZzrLY
	 zv9tJRMAe8pBw4NU52QVzCaXa3M87820UrjD4+cU7kdUqI0h9YqxHV+ilYQg+z2yr
	 UasAmio0BD+wZGQgiAu85ehEEWcnu/c36ApSUYX6KDLRXwvvIBmVO1c+DUeQx2wTN
	 jaTxC/dELmEIZOyVE0ueoO0hL5zbaMOisnOI+5fMxGGLHjUiQRPi6dhl+WgknYel0
	 irA/GkIZZ2bfhoNbqQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1M8QWA-1xVAQq31fs-00GoM9; Fri, 04
 Dec 2026 19:37:05 +0100
Message-ID: <ad66b58b-1239-463a-9e62-667f6d7c1dcf@gmx.de>
Date: Fri, 4 Dec 2026 19:36:59 +0100
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/7] parisc: perf: fix the RDR tables and add
 PA-8800/PA-8900 counters
To: Matt Turner <mattst88@gmail.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>
Cc: linux-parisc@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261127-parisc-perf-pa8800-v1-0-4f3f077010ce@gmail.com>
Content-Language: en-US
From: Helge Deller <deller@gmx.de>
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261127-parisc-perf-pa8800-v1-0-4f3f077010ce@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:5prg0zitBVzm191HQQDSqAg6EIRejMv7CM+ZcGODBmmpDcXKAQN
 5dRcRw20oFo8HGIUI9oUopXl2O5pmLFg96+9RilRrUNmleTinclmo/tSE9DvPD6WZKdKaQ6
 1aA0J9PB+qy4dpxmlAS2gTgWp5EFMjUxnusoSF5I2cxbanPVWkbbubH2MpcM1L4VBQV8CDA
 r/2xcFJWBdF65CSBqS0bA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:KSf2tcRNbwI=;GQebQ5pQBVNhoabWqPwQDDuhH8L
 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
 6dqlevovBSfbKkiitEWZ+O4Gde7F3ww5p

On 11/27/26 06:02, Matt Turner wrote:
> The first two patches fix the RDR width tables of the existing /dev/perf
> driver: the PCX-U and PCX-W tables have been swapped since the driver
> was added, and PCX-W2 needs widths of its own. Both are taken from the
> RDR description tables in the PA-8500/PA-8600 and PA-8700 PDC firmware.
> I have no PA-8x00 machine older than PA-8800 to test them on.
>=20
> The rest adds support for the PA-8800 and PA-8900 (Mako) counters, which
> /dev/perf claimed to support but could not program: they sit in RDR15
> of a second RDR chain that is shared by the two cores of a processor.
> The access sequences and the event image come from the C8000 PDC 2.13
> firmware's PDC_INTRIGUE implementation.
>=20
> The firmware's image counts only TLB misses and cycles, on the first
> core, and nothing documents the other event selections, so I found them
> on a C8000. I flipped every bit of the RDRs the image writes, one at a
> time, in sweeps of several thousand settings each, and compared the
> counts against about 30 small assembly loops with known numbers of
> loads, stores, branches, cache and TLB misses and nullified
> instructions. Many settings take an HPMC or hang the machine and need a
> reset through the BMC. The bits that select events turned out to be
> spread over three RDRs on both chains. This found cycles, stall and
> non-stall cycles, instructions with and without nullified ones, TLB
> misses of either kind, TLB handler cycles, loads and stores, D-cache
> misses, branches, taken branches and an instruction match filter.
>=20
> I expected to find at least what the PA-8500 to PA-8700 images in
> perf_images.h count, but mispredicted branches, I-cache misses, return
> stack predictions, branch abort stalls and D-cache misses inside the TLB
> handler are still missing. I also could not find any HP-UX tool that
> used the counters on PA-8800 or later. The last release of CXperf was in
> 2001, two years before the PA-8800 came out, and its HP-UX 11.11 kernel
> module does not program the PA-8x00 counters at all. Caliper was to be
> ported to PA-RISC but only ever shipped for Itanium. The PA-RISC kernel
> of HP-UX 11.31 has a cpu_is_a_MAKO flag, but nothing reads it.
>=20
> On a Mako, PA_PERF_ON currently runs pmenb on counters that have never
> been configured, and that takes an HPMC on both cores of the processor.
> Patch 4 loads the firmware's image first. Getting a report out of that
> HPMC, and out of the ones the RDR bit sweep caused, took the HPMC
> handler fixes sent as "parisc: fix the TOC and HPMC handlers on 64-bit
> SMP":
>=20
> https://lore.kernel.org/r/20261126-parisc-hpmc-fixes-v1-0-80fb55336ac6@g=
mail.com
>=20
> The two series do not depend on each other.
>=20
> Patch 5 exposes the counters as a perf events "cpu" PMU, so that perf
> stat works, and patches 6 and 7 add the stall, TLB handler, filtered,
> memory and branch events. The counters cannot interrupt and do not
> distinguish privilege levels, so there is no sampling and no exclude_*
> support. /dev/perf only loads the firmware's image and gains no new ABI.
>=20
> Tested on a C8000 (2x PA-8900, 4 CPUs, 1.1 GHz) together with the cr16
> and HPMC series: on every CPU, alone and with all four counting at once,
> a pinned loop of known instructions counts 1.0011-1.0014 of them, also
> over 18 * 10^9 instructions and eight counter wraps, and the cycle count
> read through /dev/perf runs at 1100.6-1101.5 MHz. The memory, branch and
> filter events count the expected number per iteration of small loops of
> loads, stores, branches and adds. Events that would disturb the other
> core of a processor wait while it has events, and /dev/perf and perf
> events refuse each other with EBUSY.
>=20
> ---
> Matt Turner (7):
>        parisc: perf: swap the PCX-U and PCX-W RDR tables
>        parisc: perf: add an RDR table for PCX-W2 (PA-8700)
>        parisc: perf: add PA-8800/PA-8900 RDR and DR2 access
>        parisc: perf: program the PA-8800/PA-8900 counters
>        parisc: perf: add a perf events PMU for PA-8800/PA-8900
>        parisc: perf: add PA-8800/PA-8900 event sets and an instruction f=
ilter
>        parisc: perf: add PA-8800/PA-8900 memory and branch events
>=20
>   arch/parisc/kernel/Makefile          |   5 +-
>   arch/parisc/kernel/perf.c            |  88 +++++-
>   arch/parisc/kernel/perf_asm.S        | 163 ++++++++++
>   arch/parisc/kernel/perf_event_mako.c | 586 +++++++++++++++++++++++++++=
++++++++
>   arch/parisc/kernel/perf_mako.c       | 565 +++++++++++++++++++++++++++=
++++++
>   arch/parisc/kernel/perf_mako.h       |  88 ++++++
>   arch/parisc/kernel/perf_mako_image.h | 208 +++++++++++++
>   7 files changed, 1685 insertions(+), 18 deletions(-)
series applied.

Thanks!
Helge
