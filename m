Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010546;
	b=K8XKjAH8i6NjrBVnkskdfcKsk25kdYnnrMGCPukqGA1BXyJwXHeS437RMECzAJklN4X7
	 1Ofj8r9mqB5Hw3oOR++18gVDeyqEH7hnwvRLPRkjxTFNMhzoptWln6miospv25KBlgIKK
	 NIPEj2rNi3qZkb3J9ekpy8D6me9MWGEKEkEWhi7mRbzZVHuww5f0x5DTg5lutfIBzuFQb
	 vcRor5ytbqWTgZ0Jn/AQKiPlHwF2dEEsV+VTi4hn5UOkCffOTvNwx9wNf+qf/DKd9+Ff5
	 cIOCRSUR8wPECAu9tQGw6uP/LMOg/KAowfaDLq8yudNWrWA/MrooTAgmC1mOje40MrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5UlMSW8TVBxuXM+r8A/4ZZOmZ8tTBkEpI34l01m8NIM=;
	b=E0HtqFko0t3gCbROkBdVOaLiFEVwW8IzDj0KhKWEVNW5JcWBKJII2sDUAw1kg7/a34aX
	 ILope2A85RzqvUiiUhdQGrajXFgDlgiOD+oHoVVY6LIf7WOEgn2zTLmpwsErNVtBY3uSH
	 LoTrB0Y6jE6wwCOK06GDmOYXqQBeYzyVZD7mgBCaoQA9oqAi9kMZ9DA2FiRXGOmrXe+4T
	 Lv3RDzJ+R+0rg/JOL3N8cq4yGFwQj0WWFklpdwZtH1ResNMF88fIt/LJOjYpL5TMy5Cao
	 aNWgqTtOF22kuO3Ic2SlDpSmmQdhFn6DF0/V6XHl8byAv/YVfKKBjq7TY68ciH4CMvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AJHHm2v2;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE74606A6A6
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 17:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAE74606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AJHHm2v2
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc28257948so10859705e9.3
        for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 09:35:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797010544; x=1797615344; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5UlMSW8TVBxuXM+r8A/4ZZOmZ8tTBkEpI34l01m8NIM=;
        b=AJHHm2v2R5/dRVeJ5kbXlS085pVtc7p1iW/DHwFL61qM0AYDnA9AKMSPkN1MK5zXzp
         YmpPu/TulvgEUHD9LsTmZj+nd0oG7VEqpzKG1oFWEg8YymV8SOGSzbJpxF+SDD+fqDnX
         T9hDNvr7rSVNch5D1ko6B9AzV352khGgaC/23zS4W24sQsKh6KuGrDjI/zZLShiSIgNw
         21C1TjFsAY5b7Y18079neX9uLv7w/6HSCw/OVejUd4ro+B/dIQj7opiSvFCa0Phpukgo
         qWqluw42En90Skisy8VLZKLQPvpDb1wWjjhCTQHFGddc+jD/obz+GYK5vTCPTU8MBFB8
         MR6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010544; x=1797615344;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5UlMSW8TVBxuXM+r8A/4ZZOmZ8tTBkEpI34l01m8NIM=;
        b=RF949sW2qGErPDkJ9Td7xu/1B77PwjlYBUCMfD/tnM/1e79QIHCAltgKFo96xxbU/0
         cBym7aWiufoZcneKitUprvP0bAofOwpMfK8kIVg/y14vjAY3F5X4r4uYhYCtQLIY+ez4
         gpSl9gx+/lMQstmMv8c3G5yvxATuEqOdG1GySAMFZbJC491hLx1oUBLoaEUpA4WY6bRD
         2h7ktpSeQA+Rdmcs+Bmm5j1F9de3Ws58LZfRIwOsF6WE0JUC6rv7fJZkBSeVpb+uZJTE
         bDAFM3lbzwJajhNhYX3dR+44BlNFPK3gY1ONZ+GZ5odKC1HPOZSa0RUeP3nT+TQrM1w2
         yI3w==
X-Forwarded-Encrypted: i=1; AL+hErEAPwOkaPhK+ZyBEpfuLgl8921H9ln6znsVWv02cVtFIFjcf2fQMzRySsbkvfhPgmCDYPzo/yw7W6NGEcrpIvqZ@vger.kernel.org
X-Gm-Message-State: APuU4Z/jOib7N6+UK+opsDkYh53/2P/uw68eIKYGARcAsha27HAkkkNy
	JU42rD3d1dOYe0KQ2RN2nGZQ4yWWwvaG3BlgF38M1f8ZOGwE7J5Bjav8y9kxfX3RmUY=
X-Gm-Gg: AZFdTZd/ThLfdnVoARyO5TfxV2EX58Q+VYVtTEZ7i09WxonnFJNzFbu4iWGxibMliva
	JsLtZz56GdxlZWDlAtIa6VnuwJy8Ld1TSiLNofJVBVYs4IKmqA732s7uK16ilBPtRKpJFFta0LK
	x3vyTaxFZVqdaN+IE+omGMYGPSgPt5XEwf9u6O1jbvxWUkKyymNyKHEebNBmoCOq3DxXZf3/QfU
	A4LSfsXqUz24Res/oP7ok+EZMp0dO9pDI6F5EQoNgx0w06ydkSA8qLYSbaoeo2GZ3sCBidqkVO+
	PXWw8qzO4KC88PZlVtbH4zIcCcPIegflRBAX/+DMBSinrqPqlUJ3b74fg7yBL3X7v1F7rgLsVss
	bBqtK3XIpVB4ubJql/YcIcflYkLlNLOnWLc9/iExkgN8nySbwUTtstJ/fivp+k0fmFRbi7yAIyH
	4XenhAV0smUNDaXLLFYI2WX1+xek0dKKNSTJkUc8+wlPTG9Qv/gyq5lh5ahmIDHiWsiWUd4AGqd
	VA+Gre/Yy+9N9IdRGeVHlWevFVhFYenDC7PgDyy6Km440+yVLsu5HYjzsFV9RayBzBzFgmB8S9z
	bG8X7Qes1C/JeIhmi7veDQeQjM98JTm6Vg==
X-Received: by 2002:a05:600c:470a:b0:4bc:29f5:f2d3 with SMTP id 5b1f17b1804b1-4bc29f604b1mr56082965e9.11.1797010544047;
        Fri, 11 Dec 2026 09:35:44 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7a242sm6891943f8f.25.2026.12.11.09.35.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:35:43 -0800 (PST)
Message-ID: <38653315-6ee5-4737-95a7-c89722dac5f1@linaro.org>
Date: Fri, 11 Dec 2026 17:35:42 +0000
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
 <039d27d9-4385-43eb-ae07-3e903770b198@linaro.org>
 <CAP-5=fUSb+z0m3_OYt=1GfeiYOo6+Q7J-K5RgcsxnuxGd7Nn9w@mail.gmail.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <CAP-5=fUSb+z0m3_OYt=1GfeiYOo6+Q7J-K5RgcsxnuxGd7Nn9w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 11/12/2026 16:40, Ian Rogers wrote:
> On Fri, Dec 11, 2026 at 7:07 AM James Clark <james.clark@linaro.org> wrote:
>>
>>
>>
>> On 11/12/2026 02:29, Ian Rogers wrote:
>>> LoadEvents() in metric.py scans model directories and their parent
>>> architecture tree for any filename ending in ".json". Editor lockfiles
>>> and backup files ending in ".json", such as Emacs dangling symlinks
>>> (".#cache.json"), hidden files (".cache.json"), multi-dot backups
>>> ("cache.bak.json"), or git mergetool backups ("cache_BACKUP_*.json"),
>>> can crash LoadEvents() with FileNotFoundError or pollute the loaded
>>> event set. Likewise, metricgroups.json files contain JSON objects
>>> rather than event arrays, and leftover generated files
>>> (extra-metrics.json, extra-metricgroups.json, legacy-cache.json) do not
>>> define raw PMU events.
>>>
>>> Add reusable IsValidDirName() and IsValidJsonFilename() helpers along
>>> with _iter_event_dicts() to filter filenames, check os.path.isfile()
>>> before opening, verify parsed JSON is a list of dicts before reading
>>> event keys, and prune empty or dotted/hidden subdirectories during
>>> os.walk().
>>>
>>> Fixes: 6bd6c5ef6c7a ("perf jevents: Add load event JSON to verify and allow fallbacks")
>>> Fixes: e205952db771 ("perf jevents: Validate that all names given an Event")
>>> Signed-off-by: Ian Rogers <irogers@google.com>
>>> ---
>>>    tools/perf/pmu-events/metric.py | 105 ++++++++++++++++++++++----------
>>>    1 file changed, 74 insertions(+), 31 deletions(-)
>>>
>>> diff --git a/tools/perf/pmu-events/metric.py b/tools/perf/pmu-events/metric.py
>>> index 5a8418347fcb..c62d0f10948f 100644
>>> --- a/tools/perf/pmu-events/metric.py
>>> +++ b/tools/perf/pmu-events/metric.py
>>> @@ -6,13 +6,70 @@ import json
>>>    import os
>>>    import re
>>>    from enum import Enum
>>> -from typing import Dict, List, Optional, Sequence, Set, Tuple, Union
>>> +from typing import Any, Dict, Iterator, List, Optional, Sequence, Set, Tuple, Union
>>>
>>>    all_pmus: Set[str] = set()
>>>    all_events: Set[str] = set()
>>>    experimental_events: Set[str] = set()
>>>    all_events_all_models: Set[str] = set()
>>>
>>> +# Generated JSON filenames written into the output tree rather than checked in.
>>> +GENERATED_JSON_NAMES = frozenset({
>>> +    'legacy-cache.json',
>>> +    'extra-metrics.json',
>>> +    'extra-metricgroups.json',
>>> +})
>>> +
>>> +# Backup files created by git mergetool end in .json and would otherwise look
>>> +# like valid topic tables.
>>> +_MERGETOOL_BACKUP_RE = re.compile(r'_(?:BACKUP|BASE|LOCAL|REMOTE)_\d+\.json$')
>>
>> This is probably ok, but does seem slightly fragile and potentially
>> incomplete. Could we not use git to report if the json folder tree is
>> dirty? As far as I know we already pretty much require git as part of
>> the build.
>>
>> Practically, I'm sure someone won't add any real metrics like
>> "_BASE1...json", but at the same time other things like shell test
>> discovery is vulnerable to the same problem, so fixing it here with a
>> hard coded list doesn't feel right.
> 
> Good point — a hardcoded pattern can't catch every possible stray file.
> Two constraints keep us from relying purely on git:
> 
> 1. Tarball/distro builds (including `make tarpkg`) and standalone runs
>     like `tests/shell/jevents_bad_key.sh` don't have a `.git` directory
>     (similar to how `util/PERF-VERSION-GEN` falls back when `.git` isn't
>     present).

Isn't it ok to do a bad build in a tarball build where someone has a 
dirty checkout? Seems like an unlikely scenario. I imagine files dropped 
in the tree would be mostly from development which implies presence of 
git. It doesn't have to be perfect.

> 2. Filtering strictly to tracked files (`git ls-files`) would silently
>     skip a newly added untracked `.json` file while developing new PMU
>     events before `git add`, and we still need the structural/generated
>     checks (`os.path.isfile()`, `isinstance(data, list)`, dotfiles, and
>     `GENERATED_JSON_NAMES` for old->new in-tree bisects).

Yeah that could be annoying, I didn't think of that.

I don't know how obvious it would be if we added something like a readme 
in the json root to say "Only checked in files are considered for the 
build"? It's not such a different requirement than for source files, for 
those only ones manually added to the Makefiles are actually compiled. I 
suppose the nuclear option is to have a hardcoded list of json files in 
a Makefile that's passed to the generator script? That would match the C 
build rules, and could be less annoying than some of the obvious 
problems we've had with json file discovery. I don't think agents would 
have an issue with keeping it up to date. And that also solves a lot of 
stale build issues when there are deleted files, because you have to 
explicitly remove them from the list.

> 
> How about a compromise: when inside a git worktree, have `jevents.py`
> check `git ls-files --others --exclude-standard` under the arch
> directory (only when `pmu-events.c` is actually regenerated, so zero
> overhead on incremental builds) and emit a warning if untracked files
> are present, while keeping the filename check as the fallback for
> non-git builds / dangling lockfiles / bisect leftovers? Or if you and
> Namhyung prefer keeping v4 as-is (or dropping `_MERGETOOL_BACKUP_RE`
> and relying on the git warning), I'm happy to go either way.

I would say a warning for git worktrees and no fallback at all for 
non-git. I'd prefer simplicity over other things like speed and 
completeness, but I'm also not that set on anything in particular.

> 
> Thanks,
> Ian
> 
>>> +
>>> +
>>> +def IsValidDirName(name: str) -> bool:
>>> +  """Return True if a directory under arch/ should be traversed."""
>>> +  return bool(name) and '.' not in name
>>> +
>>> +
>>> +def IsValidJsonFilename(name: str, skip_generated: bool = False) -> bool:
>>> +  """Return True if filename looks like a PMU event/metric JSON table.
>>> +
>>> +  Skips hidden dotfiles (including Emacs '.#*' lockfiles), multi-dot backup
>>> +  copies (e.g. 'cache.bak.json', 'cache.orig.json'), git mergetool backups,
>>> +  and optionally generated filenames when scanning checked-in sources.
>>> +  """
>>> +  if name.startswith('.') or not name.endswith('.json'):
>>> +    return False
>>> +  if name.count('.') != 1 or _MERGETOOL_BACKUP_RE.search(name):
>>> +    return False
>>> +  if skip_generated and name in GENERATED_JSON_NAMES:
>>> +    return False
>>> +  return True
>>> +
>>> +
>>> +def _is_valid_event_json(filename: str) -> bool:
>>> +  """Return True if filename is a checked-in PMU event JSON table."""
>>> +  return (IsValidJsonFilename(filename, skip_generated=True) and
>>> +          not filename.endswith('metricgroups.json'))
>>> +
>>> +
>>> +def _iter_event_dicts(directory: str, filename: str) -> Iterator[Dict[str, Any]]:
>>> +  """Yield event dicts from a valid checked-in event JSON file."""
>>> +  path = os.path.join(directory, filename)
>>> +  if not (_is_valid_event_json(filename) and os.path.isfile(path)):
>>> +    return
>>> +  try:
>>> +    with open(path, encoding="utf-8") as f:
>>> +      data = json.load(f)
>>> +  except json.decoder.JSONDecodeError:
>>> +    # Ignore partially written JSON files if present.
>>> +    return
>>> +  if not isinstance(data, list):
>>> +    return
>>> +  for x in data:
>>> +    if isinstance(x, dict):
>>> +      yield x
>>> +
>>> +
>>>    def LoadEvents(directory: str) -> None:
>>>      """Populate a global set of all known events for the purpose of validating Event names"""
>>>      global all_events
>>> @@ -25,38 +82,24 @@ def LoadEvents(directory: str) -> None:
>>>          "instructions",
>>>      }
>>>      for file in os.listdir(os.fsencode(directory)):
>>> -    filename = os.fsdecode(file)
>>> -    if filename.endswith(".json"):
>>> -      try:
>>> -        with open(f"{directory}/{filename}", encoding="utf-8") as f:
>>> -          for x in json.load(f):
>>> -            if "Unit" in x:
>>> -              all_pmus.add(x["Unit"])
>>> -            if "EventName" in x:
>>> -              all_events.add(x["EventName"])
>>> -              if "Experimental" in x and x["Experimental"] == "1":
>>> -                experimental_events.add(x["EventName"])
>>> -            elif "ArchStdEvent" in x:
>>> -              all_events.add(x["ArchStdEvent"])
>>> -      except json.decoder.JSONDecodeError:
>>> -        # The generated directory may be the same as the input, which
>>> -        # causes partial json files. Ignore errors.
>>> -        pass
>>> +    for x in _iter_event_dicts(directory, os.fsdecode(file)):
>>> +      if "Unit" in x:
>>> +        all_pmus.add(x["Unit"])
>>> +      if "EventName" in x:
>>> +        all_events.add(x["EventName"])
>>> +        if "Experimental" in x and x["Experimental"] == "1":
>>> +          experimental_events.add(x["EventName"])
>>> +      elif "ArchStdEvent" in x:
>>> +        all_events.add(x["ArchStdEvent"])
>>>      all_events_all_models = all_events.copy()
>>> -  for root, _, files in os.walk(directory + ".."):
>>> +  for root, dirs, files in os.walk(directory + ".."):
>>> +    dirs[:] = [d for d in dirs if IsValidDirName(d)]
>>>        for filename in files:
>>> -      if filename.endswith(".json"):
>>> -        try:
>>> -          with open(f"{root}/{filename}", encoding="utf-8") as f:
>>> -            for x in json.load(f):
>>> -              if "EventName" in x:
>>> -                all_events_all_models.add(x["EventName"])
>>> -              elif "ArchStdEvent" in x:
>>> -                all_events_all_models.add(x["ArchStdEvent"])
>>> -        except json.decoder.JSONDecodeError:
>>> -          # The generated directory may be the same as the input, which
>>> -          # causes partial json files. Ignore errors.
>>> -          pass
>>> +      for x in _iter_event_dicts(root, filename):
>>> +        if "EventName" in x:
>>> +          all_events_all_models.add(x["EventName"])
>>> +        elif "ArchStdEvent" in x:
>>> +          all_events_all_models.add(x["ArchStdEvent"])
>>>
>>>
>>>    def CheckPmu(name: str) -> bool:
>>

