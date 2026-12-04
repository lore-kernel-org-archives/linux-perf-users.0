Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364299;
	b=t0FaSYlpr8C64LaO/gqIunpkRqXjnhRbvDas0KL9emm65sd6m241KCOLYfFkoqzRGdqV
	 J1vUWndBeE+dVGB22pj+Oq2oF+7vJOuKyPhnQd64sMW8fCGPDapqQDgSEZ8kZZUBxqU3P
	 gMyD5a4FL92BILAw6ab1qqtGuLlq2Tr0WNICMeESh2dZcPNotLV0BK8tZC+cfpiTdf3iT
	 uSS1Gx3+UukHUy+4DACo+TY9TKePkfOxhJr0QnFmSqjUaTD7HJ0w2USpJ7W2u6+VECYzX
	 x/3lhK20cI/vsYnxOz3rA3et1Pn8R/5NNKgXxMcT7Bw+ZhUiR1qU92N1+caD6vRVGgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364299;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=JtCoZmC8j/xhfLFgEGGH1BZ2wf0CsVTSFKzjXJhBdJU=;
	b=oAVMmDCFj1aJ/sgcGQ2xnis8471B9eLBxjtuwtT9XHVeqxGLb8U/cYIk/UG9dL9R11Xc
	 J/CDRSyFA2Xu2fodVHTKF54eGz6Ko/WFM2TqbMk9IIrRU/TkN0Jip34z+XCIfW+ocrk4y
	 7e3e8YZLO5AEtq6BZWzCeDlcRKueMhJX7lXiGyNPiOnaUxFOjcPN77jg683RIc1XAcVfb
	 tPObYbl+CDWI0Egp6lZXeK///ATR9krJccxy7FdYjOYvRDW9GQ/KV1nWVsZ5KAgg+mSkE
	 AO0fWs5la8K3aj2n86d5wunYA+EPqPmwdcDe0qptBfRTNLelm1kxSU1nSFLC3VPTisw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u2PKh3Gr;
	arc=none smtp.remote-ip=91.218.175.147
Received: from mta0.migadu.com (out-147.mta0.migadu.com [91.218.175.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6743C606A322
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 06:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6743C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u2PKh3Gr
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CMXgoKqhlpdZnJPwOlhpMDvnI5eRYt01MYWt1a3cMA4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796364296; v=1; x=1796969096;
 b=u2PKh3GrG5rQZ3qz22rHOPk17eW9D2We9EuFnCg7x2FyPW7SCObcEAjV5ZzzAHMlMfxXuW6I
 ue8VJts/mOC2hbhn4MZ+twD8yxFWjG9jZ9v9gTeCTr4K2/fUHhKdGfBUDK8D3hRDPl5qJKvvWbG
 tOXogtRgKW1Lsttm/WOJaUx8=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1ee98b970c043b50;
	Fri, 04 Dec 2026 06:04:55 +0000
X-Mizu-Trace-ID: 1ee98b970c043b50
X-Migadu-Flow: FLOW_OUT
Message-ID: <8b01fed6-7b6b-42fc-af9e-8f49cc5c5ea0@linux.dev>
Date: Fri, 4 Dec 2026 14:04:44 +0800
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
Subject: Re: [PATCH bpf-next 1/4] bpf: Add log support for perf link_create
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 John Fastabend <john.fastabend@gmail.com>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>,
 James Clark <james.clark@linaro.org>, KP Singh <kpsingh@kernel.org>,
 Matt Bobrowski <matt@bobrowski.net>, Shuah Khan <shuah@kernel.org>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261202153739.57959-1-leon.hwang@linux.dev>
 <20261202153739.57959-2-leon.hwang@linux.dev>
 <DNAPR9T09HR2.20H2H7CUY4ME0@gmail.com>
 <ff1ab41f-f6ec-49bb-90a1-5cfb9277f52b@linux.dev>
 <DNBNDSJSGYHX.1AHY82UXTEESJ@gmail.com>
Content-Language: en-US
From: Leon Hwang <leon.hwang@linux.dev>
In-Reply-To: <DNBNDSJSGYHX.1AHY82UXTEESJ@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 4/12/26 12:02, Alexei Starovoitov wrote:
> On Wed, Dec 02, 2026 at 10:20 PM Leon Hwang <leon.hwang@linux.dev> wrote:
>> Perf has no equivalent of netlink extack. I'd like to pass a 'const char
>> **errmsg' to the perf attach helper, so it can return a static error
>> msg. On failure, BPF_LINK_CREATE can write the msg to the log buffer if
>> errmsg was set.
> 
> It won't help.

Okay, let me drop the change in kernel/events/core.c.

Thanks,
Leon

