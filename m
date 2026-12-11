Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002315;
	b=ejqbIVbEEFmeUj7L1TvYrCa3RPPMF4HxzhFBYV6HtO8LugeLXli//zt38dVxgrB3rChj
	 R/k8u9zzjgUGopVGHPTTtsr0lV3Kgr+tea0g7eZFROfTHsvqbXpacVFRJy0nnIoi3huTy
	 6Ndu1/w8rQkUYc66lQGcwXq9m9bxvVw/6oLVwTM6TwaIxhcMMlVSlzGjseF8OjJ972h2k
	 5yNkqSEtgu1y+XPMVLGoZpxJy0gK60+1z7p5X25/FQ6dWvuxYx1sqFMcvrcykIjJAgQ+k
	 ESy+/rDQ05OANkLZ4dyzUIPRup37J6YhEbycDksfvr+vVI0dFPg+JzlKDxrXQQLipLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002315;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eoZl/HSlpMlV7C27K+aKOFt3WBUKgT846YRvlOl3Tu4=;
	b=Vda+I14S2PDYVTbdPtAUjsgc61sJb6gfQyQwN2DSJPOiFwv+ZsVdLZMWw5+ZK7AlRMoX
	 gO7AIAG00eDufLhc+YBmjeF27rKrp1sX4kdCmq3a2ZJOPG1r3A0tmhjd7EAk7+F0gRkCy
	 6n/VSRC5MomRrTgVhNqEjmq8kwXqVJBKEN9mMvWYvEByswDMqTRuXHUdKXyZKSeQSv1Ck
	 UBzJST0KekitwJ50NpYPDlikvTYdIvrV2NANusD7NSmF0Kb5xiX0T67CHio6lgIBLqPHi
	 uVhtBH3tnUp3uSxAZ95LwVNI4W778HQRjdBLZM8MVwP5qJ37GRQFf6qEDW95z8Y4Y6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IrnSAjI+;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC45606A31A;
	Fri, 11 Dec 2026 15:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAC45606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IrnSAjI+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797002315; x=1828538315;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=eoZl/HSlpMlV7C27K+aKOFt3WBUKgT846YRvlOl3Tu4=;
  b=IrnSAjI+eh5Z3Mj7r6+Lp+jkHN3afTimImTrcwcLv74VwJRmnxdedeAl
   Y/d30Nom0Z8ZwaE++zdQnJFYD1rxXTMQyMZOre7XDdOB5f8637IxmS5tt
   TAnowLeeB2ZxUOp8A1kIZMykgcIk1V1JlKgZ64WK/JNe8ZOzWC4xCqEgP
   IrG5n0vIjFjg7uKQtcUAWHpg5qJtwYyi5c5ZZCPplBDW+gNQWmnbJhr8Q
   ymkc+cqhsbl2EFDDIwPE7fGRK+fLtkV9Gl7znrcHKHeLrnEqMS2Q0iLy/
   WMkjF3OI3ftnnLE3sXQU+lYkL7ukT8goc7zCP/2LIKGewXGAEqUZQcb34
   Q==;
X-CSE-ConnectionGUID: rrgsxLIrS4+aohhsxWLKyg==
X-CSE-MsgGUID: vyK0srSmR/eBjcLb2GSEVg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6098747"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6098747"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:18:35 -0800
X-CSE-ConnectionGUID: FDroopyeQEGC7+qBjRu0iA==
X-CSE-MsgGUID: PaGtNOrQSg2v4FzmTtmOKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16056924"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.109.120]) ([10.125.109.120])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:18:33 -0800
Message-ID: <fdc0d4a1-27f0-4141-867c-b924a8aa2936@intel.com>
Date: Fri, 11 Dec 2026 07:18:31 -0800
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] MAINTAINERS: Add Aveline Noir as coretemp maintainer
To: Guenter Roeck <linux@roeck-us.net>, Aveline Noir <jm5905938@gmail.com>
Cc: Jean Delvare <jdelvare@suse.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 =?UTF-8?Q?Asaf_Nuri_Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
References: <20261211-hwmon-coretemp-maintainer-v1-1-1aeca7b6cbe2@gmail.com>
 <bcc7ec3b-71c0-4146-82cf-05e4d9414faf@roeck-us.net>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <bcc7ec3b-71c0-4146-82cf-05e4d9414faf@roeck-us.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 06:08, Guenter Roeck wrote:
> On Fri, Dec 11, 2026 at 10:22:51PM +1100, Aveline Noir wrote:
>> The coretemp driver is orphaned. I'd like to volunteer to maintain it
>> and share the workload with the hwmon maintainers.
>>
>> Signed-off-by: Aveline Noir <jm5905938@gmail.com>
> Sure, why not. Applied.
> 
> Asaf, if you would like to add yourself as maintainer as well,
> please feel free to do so.

Not my subsystem, but I was cc'd on this, so I'll offer my opinion.

Aveline, it's great you're contributing and volunteering. We as
maintainers need *lots* of help from other humans these days. But the
way I'd ideally like this to happen is to see a record of contributions
over months or years _followed_ by recognition in the MAINTAINERS file.

A quick git log shows a single contribution from you to the area:

	 coretemp.c |    9 +++++----
	 1 file changed, 5 insertions(+), 4 deletions(-)

	commit 19ed1ea2376ae7b3b36b96c0965ec1c918060360
	Author: Aveline Noir <jm5905938@gmail.com>
	Date:   Sat Dec 5 17:12:43 2026 +1100

	    hwmon: (coretemp) Fix missing sensors with uneven core...

This is a good start, but timed a bit early for a "M:" entry. Maybe
starting as a reviewer would be more appropriate.
