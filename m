Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001658;
	b=cZeP47WmDvPUAktYVY5cQKO9QPeBIl8o9LFd8R96uRuH9s8ZeQdzitzFVKktCUpCwK2i
	 IIRA3XrRHU0Rnuei0QviMVoFxogzc19HJyIYIYnjEvfnuOuMfPl6xa5yu+Rveblxx+5zD
	 XPITZG2vchUInzVBvWAps2MHl1fa0KevIMZ8j6Jc6rsRoFWtODEwp2SPqNqA3/+Z0zpTs
	 BhfsAH3FMlhN13oXFYj2BnvrIj6xuTzC4/9meswMAildJ1zFL/n2betmd67+EPXJ7GHlN
	 iidOnz8GJm7CSG//oFDJ6/rTkghBMnb9Opdljw/pCyTKvwgwDrvJPFOQFWuzA+qAN1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Mvgo6dqIRbEqhog8bYZP89yzN4n5cFXhzDT76T/pEjY=;
	b=ntTSNmbgZWE4MnaSCQQEbGVT1pf2Dxz5Xu6q04x1AaCpbfxmfrbCIH7eFRKbwHs3sRod
	 U7GzT+KlqBnntfX6AMtpv2YikvZHZyWfXcpQbNem47w9jX3vu/aVN2HoqUAuVKKXGPn/M
	 PkZkTSjmvvYoRt+lgcnZYE1qtVAu0bB2IEjxShNEFWJs+RyyaysgPtpztIUiiOTU3rhoc
	 XuyVSV2tjisZLw5HctSHp3RaYt1i4v7lEOPsporzGfOZ5bSmV11FE3FpDrGB16P0l7ldz
	 PMFBfEHIy3F9wFGoYt3pGTNrldlxqnN7Ias9+LAbdAidq5eCqzTU96ijmQIxenb3tnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=efSmb2Qz;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55765606A327
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 15:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55765606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=efSmb2Qz
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so8910825e9.2
        for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 07:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797001656; x=1797606456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mvgo6dqIRbEqhog8bYZP89yzN4n5cFXhzDT76T/pEjY=;
        b=efSmb2Qzy3cMJkttL+QSgoxgd1RH4H3TglR0oNoUJgtCy4D3Rx79ilDwAD9241Er5w
         tKOpxgKgYWnEeWswCgbEMbV4mWf/7AyFH/tq7tuKmfS5BTjJzNlSvZ7YgrsKOrBR4jua
         YdrBx2B/OTz2Kj9kkqhsx/6ygtatPIjTFw1dlHcx/aR5FEO0o2gBCgOQ2uVvCQEG/G7c
         6F4N/VM/gczbpZDz/eBCJWsmSKjMPdSpcWV3PxmNOy/lN3ruTAVeT/67ezLwZN4XsXQh
         gAnj4mdOAKYHvUuQc6mclptKeIKUIiE+DAjGptZKpcetoGsoi4A/hCLuPag3rkYCNi5J
         pZJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001656; x=1797606456;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mvgo6dqIRbEqhog8bYZP89yzN4n5cFXhzDT76T/pEjY=;
        b=vQephN3H2TUSrhyH3I82NWKYCvdaCx/43ZXnD6MQN72EvlD81IlfBkyyYSQoSmErHu
         YolX0ADkmGGxHI/rNBIt1jfI8rLgd9fHxQxxmOMNsw/Df17629GH/GjcIwNRzF7Jws8J
         02E7FHi7nTkX4wKxdUggBFydkUtBp0x9G/cvbAILmT2gzKRtWrKDZ7pqwp0cPc+ZMkqs
         2tM+dxuB3DAvxUF2msfteAu0NM/zgpbC0/kh2f+3JXGfl2MyMYr+LShZr+9x8rGL5WPA
         7g5x79GmeLL+vFugoen63t7zxdm8FB9TiU9v5JYVKWQ78ZvuoOKNgo+QXVwHcBTSO49T
         /VWw==
X-Forwarded-Encrypted: i=1; AL+hErFaEsh1vYnCgXsNPUNuNRo3tfRRH1IOVyCONR11IWVfKsM+XeMq86f0vrLJGsgFO8MpCNyJbw3CrU8O2xeYhXq6@vger.kernel.org
X-Gm-Message-State: APuU4Z+6/tWEBfMg6QYSN8OjWOoJzjrLZOZcwYhyVznwpkZikHqcdu14
	En/GojCh6UZ7hyWhAmE4AKKKS32PE9ntFWW/m6yVsiAERoLYK1QMysgBczMybuNzL8M=
X-Gm-Gg: AZFdTZfyZi/EXrhF/nNysR1K/IBDjfSD8S9pYDU+HBCXNx0h2ZjPyYpVvSWliFjQnZn
	mMHpxor9Ed8twFjDoR8MypMgW/vEaGdexugIX7jAxqkP+WhhDTum7yf5jQAm5Ej54sGsQ61UyfJ
	FKhmfrKQyhlIZpAdwZlWczNTi/wZM9douNSfp5p+syTx3lrf61/EbS9CUaOxZJdsv1zPahDwvFt
	6Ggi7ARmL0zmUkApW3VOI4RaNVhQW2Ymk6vGXUZNcS/CQpDEvnVxErTE14NE9mQOcmdZ65RchsO
	iNisb4rJaiUAmOQKMbDiqdloHF7mNQtjuBt2HJDPBIqNzMD8Im0aun+cyL7/XjhGsSgBVj3EyTT
	Glvcj/t/T2QSZhsIaa4LF8aJLKOZQhh5H3p+IpQk4ES6OohXoVSEwgBiiSLWGKsykx7ic4/Ouna
	HSd7BFn3JeeUbHvg/07qJmRpatkAadoVTjb20DJUHt97ZlA5JitbPUCMGPLWPLl3bkKRmiH1ZBq
	mVeK2nSUABUpF7FBLwOMTyBicKRiiCucJJ+r7T1VDsft966Y4P8QWghqCUh4C7yGSnU//oFCIEP
	PRqGPXImwPaALyrTU9d23PmEu5hazMP3gw==
X-Received: by 2002:a05:600c:c104:b0:4bc:2368:13b8 with SMTP id 5b1f17b1804b1-4bc27a3d992mr52682925e9.29.1797001655737;
        Fri, 11 Dec 2026 07:07:35 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc29f65e3bsm54646955e9.0.2026.12.11.07.07.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:07:35 -0800 (PST)
Message-ID: <039d27d9-4385-43eb-ae07-3e903770b198@linaro.org>
Date: Fri, 11 Dec 2026 15:07:34 +0000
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
Subject: Re: [PATCH v4 02/11] perf pmu-events: Ignore backup and non-event
 JSON files in metric.py
To: Ian Rogers <irogers@google.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>
References: <20261211022943.4144106-1-irogers@google.com>
 <20261211022943.4144106-3-irogers@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261211022943.4144106-3-irogers@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/12/2026 02:29, Ian Rogers wrote:
> LoadEvents() in metric.py scans model directories and their parent
> architecture tree for any filename ending in ".json". Editor lockfiles
> and backup files ending in ".json", such as Emacs dangling symlinks
> (".#cache.json"), hidden files (".cache.json"), multi-dot backups
> ("cache.bak.json"), or git mergetool backups ("cache_BACKUP_*.json"),
> can crash LoadEvents() with FileNotFoundError or pollute the loaded
> event set. Likewise, metricgroups.json files contain JSON objects
> rather than event arrays, and leftover generated files
> (extra-metrics.json, extra-metricgroups.json, legacy-cache.json) do not
> define raw PMU events.
> 
> Add reusable IsValidDirName() and IsValidJsonFilename() helpers along
> with _iter_event_dicts() to filter filenames, check os.path.isfile()
> before opening, verify parsed JSON is a list of dicts before reading
> event keys, and prune empty or dotted/hidden subdirectories during
> os.walk().
> 
> Fixes: 6bd6c5ef6c7a ("perf jevents: Add load event JSON to verify and allow fallbacks")
> Fixes: e205952db771 ("perf jevents: Validate that all names given an Event")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
>   tools/perf/pmu-events/metric.py | 105 ++++++++++++++++++++++----------
>   1 file changed, 74 insertions(+), 31 deletions(-)
> 
> diff --git a/tools/perf/pmu-events/metric.py b/tools/perf/pmu-events/metric.py
> index 5a8418347fcb..c62d0f10948f 100644
> --- a/tools/perf/pmu-events/metric.py
> +++ b/tools/perf/pmu-events/metric.py
> @@ -6,13 +6,70 @@ import json
>   import os
>   import re
>   from enum import Enum
> -from typing import Dict, List, Optional, Sequence, Set, Tuple, Union
> +from typing import Any, Dict, Iterator, List, Optional, Sequence, Set, Tuple, Union
>   
>   all_pmus: Set[str] = set()
>   all_events: Set[str] = set()
>   experimental_events: Set[str] = set()
>   all_events_all_models: Set[str] = set()
>   
> +# Generated JSON filenames written into the output tree rather than checked in.
> +GENERATED_JSON_NAMES = frozenset({
> +    'legacy-cache.json',
> +    'extra-metrics.json',
> +    'extra-metricgroups.json',
> +})
> +
> +# Backup files created by git mergetool end in .json and would otherwise look
> +# like valid topic tables.
> +_MERGETOOL_BACKUP_RE = re.compile(r'_(?:BACKUP|BASE|LOCAL|REMOTE)_\d+\.json$')

This is probably ok, but does seem slightly fragile and potentially 
incomplete. Could we not use git to report if the json folder tree is 
dirty? As far as I know we already pretty much require git as part of 
the build.

Practically, I'm sure someone won't add any real metrics like 
"_BASE1...json", but at the same time other things like shell test 
discovery is vulnerable to the same problem, so fixing it here with a 
hard coded list doesn't feel right.

> +
> +
> +def IsValidDirName(name: str) -> bool:
> +  """Return True if a directory under arch/ should be traversed."""
> +  return bool(name) and '.' not in name
> +
> +
> +def IsValidJsonFilename(name: str, skip_generated: bool = False) -> bool:
> +  """Return True if filename looks like a PMU event/metric JSON table.
> +
> +  Skips hidden dotfiles (including Emacs '.#*' lockfiles), multi-dot backup
> +  copies (e.g. 'cache.bak.json', 'cache.orig.json'), git mergetool backups,
> +  and optionally generated filenames when scanning checked-in sources.
> +  """
> +  if name.startswith('.') or not name.endswith('.json'):
> +    return False
> +  if name.count('.') != 1 or _MERGETOOL_BACKUP_RE.search(name):
> +    return False
> +  if skip_generated and name in GENERATED_JSON_NAMES:
> +    return False
> +  return True
> +
> +
> +def _is_valid_event_json(filename: str) -> bool:
> +  """Return True if filename is a checked-in PMU event JSON table."""
> +  return (IsValidJsonFilename(filename, skip_generated=True) and
> +          not filename.endswith('metricgroups.json'))
> +
> +
> +def _iter_event_dicts(directory: str, filename: str) -> Iterator[Dict[str, Any]]:
> +  """Yield event dicts from a valid checked-in event JSON file."""
> +  path = os.path.join(directory, filename)
> +  if not (_is_valid_event_json(filename) and os.path.isfile(path)):
> +    return
> +  try:
> +    with open(path, encoding="utf-8") as f:
> +      data = json.load(f)
> +  except json.decoder.JSONDecodeError:
> +    # Ignore partially written JSON files if present.
> +    return
> +  if not isinstance(data, list):
> +    return
> +  for x in data:
> +    if isinstance(x, dict):
> +      yield x
> +
> +
>   def LoadEvents(directory: str) -> None:
>     """Populate a global set of all known events for the purpose of validating Event names"""
>     global all_events
> @@ -25,38 +82,24 @@ def LoadEvents(directory: str) -> None:
>         "instructions",
>     }
>     for file in os.listdir(os.fsencode(directory)):
> -    filename = os.fsdecode(file)
> -    if filename.endswith(".json"):
> -      try:
> -        with open(f"{directory}/{filename}", encoding="utf-8") as f:
> -          for x in json.load(f):
> -            if "Unit" in x:
> -              all_pmus.add(x["Unit"])
> -            if "EventName" in x:
> -              all_events.add(x["EventName"])
> -              if "Experimental" in x and x["Experimental"] == "1":
> -                experimental_events.add(x["EventName"])
> -            elif "ArchStdEvent" in x:
> -              all_events.add(x["ArchStdEvent"])
> -      except json.decoder.JSONDecodeError:
> -        # The generated directory may be the same as the input, which
> -        # causes partial json files. Ignore errors.
> -        pass
> +    for x in _iter_event_dicts(directory, os.fsdecode(file)):
> +      if "Unit" in x:
> +        all_pmus.add(x["Unit"])
> +      if "EventName" in x:
> +        all_events.add(x["EventName"])
> +        if "Experimental" in x and x["Experimental"] == "1":
> +          experimental_events.add(x["EventName"])
> +      elif "ArchStdEvent" in x:
> +        all_events.add(x["ArchStdEvent"])
>     all_events_all_models = all_events.copy()
> -  for root, _, files in os.walk(directory + ".."):
> +  for root, dirs, files in os.walk(directory + ".."):
> +    dirs[:] = [d for d in dirs if IsValidDirName(d)]
>       for filename in files:
> -      if filename.endswith(".json"):
> -        try:
> -          with open(f"{root}/{filename}", encoding="utf-8") as f:
> -            for x in json.load(f):
> -              if "EventName" in x:
> -                all_events_all_models.add(x["EventName"])
> -              elif "ArchStdEvent" in x:
> -                all_events_all_models.add(x["ArchStdEvent"])
> -        except json.decoder.JSONDecodeError:
> -          # The generated directory may be the same as the input, which
> -          # causes partial json files. Ignore errors.
> -          pass
> +      for x in _iter_event_dicts(root, filename):
> +        if "EventName" in x:
> +          all_events_all_models.add(x["EventName"])
> +        elif "ArchStdEvent" in x:
> +          all_events_all_models.add(x["ArchStdEvent"])
>   
>   
>   def CheckPmu(name: str) -> bool:

