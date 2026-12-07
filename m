Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.56.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626232;
	b=Dv2ZYTUPMSnjxiHT/css+XDODYcqmYhwfwdrP/XXqC7yKCJVcRNO7K2EoAWOxZBZck9t
	 8Q2EU0RHnJtOmcXwxKxafeIdW4GfRhlnN9N+vPiOuYX+jK7b4EZkLoBGZHqYO2vv69FV3
	 ZffSJ0L3icmnVc8cRkHk7qb8m80D7EDoCoVy464wuhkti0PEP559uowttSEpfpaF8uYiw
	 wvM8bDLr6axYZ7FIm+ZtOJMWA2qYTNGBgKEExFf/t/WRqOc7l3NhgfL+QqHWt5G4Rjc2j
	 3lQa6AManSzGUyxzgqx/5eImNr+O1P6yU9E+4y80GTTWAoaeYuvZa4jFKO6ghBXRihw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626232;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=/wKmsg/nEJZPdypSml8HlAMDHYG2kKLM2nr8iqhWcjY=;
	b=n7y/Ody6SPrAuLdfbsV92ujS9+YeF3l04TFZT6+vUP0Q2TrYoWL0aphWV0kWy1Ulz9kL
	 VOCwwBlMw9qxtH/+oknOADF43/pusofm59kJRwXvSD/h2Pgwnp4iiftedLrAXd+mD8mBv
	 gpgtjhKBe3xFtiGM8VmEhFlgnLrPXolwGZ4x4TJ+od5LIcsqyE2EW0lXrdntFegE0zkNa
	 HP7hNUJJAFj1T0+h6KkAw4Uz49KMw6IQgTXK7qQ5u4WDUXzn/SHD+NIJSDtvn1wxUCNox
	 ob2wJEoJ7jC3JUnht4lAaXObp/D0NIZTh1r7ksT/fXa8NgyqtXXykpu8UgV56Au0TRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=3mdeb.com;
	spf=pass smtp.mailfrom=3mdeb.com;
	dkim=pass header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=CZkurOyf;
	arc=none smtp.remote-ip=46.105.56.233
Received: from 8.mo576.mail-out.ovh.net (8.mo576.mail-out.ovh.net [46.105.56.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99941606A31F
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 06:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99941606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=CZkurOyf
Received: from director6.ghost.mail-out.ovh.net (unknown [10.110.54.143])
	by mo576.mail-out.ovh.net (Postfix) with ESMTP id 4jjXmH55xCz5w5J
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 06:50:23 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-vqkwn (unknown [10.109.231.97])
	by director6.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 3EAB38016B;
	Mon,  7 Dec 2026 06:50:23 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.114])
	by ghost-submission-7ccd8bbbb6-vqkwn with ESMTPSA
	id iRpFBy9XFmsdnycAumq0tw
	(envelope-from <filip.golas@3mdeb.com>); Mon, 07 Dec 2026 06:50:23 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-114S008461fc6a7-9a93-4257-898b-52627417aac0,
                    36C03C0CAD89D9D46E7068658BDE17DFAC728EAD) smtp.auth=filip.golas@3mdeb.com
X-OVh-ClientIp:213.192.77.249
From: =?UTF-8?q?Filip=20Go=C5=82a=C5=9B?= <filip.golas@3mdeb.com>
To: ilpo.jarvinen@linux.intel.com
Cc: filip.golas@3mdeb.com,
	hansg@kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux@roeck-us.net,
	michal.kopec@3mdeb.com,
	platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH v4 3/3] platform/x86: dasharo-acpi: Add EC fan curve support
Date: Mon,  7 Dec 2026 07:50:22 +0100
Message-ID: <20261207065022.1981964-1-filip.golas@3mdeb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <e3261eef-08d7-c3aa-601e-647decbfcf08@linux.intel.com>
References: <e3261eef-08d7-c3aa-601e-647decbfcf08@linux.intel.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 6282240008986226438
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTEfEK2Ciin2uGfsBQkPTV2xewQr4Z3XDhC2yH6IrC6hHv+jFpr3mvmPopB5wHmOsm7Rmy//eia0iTv7loLGvk9kJKY6EXHrjPvx0wUNhXV7Y2856TGoxS9Amzmh2ULdma7KI5oH8GqBp9Cm+HaWuf9pySK6wr8QYOs+nAbGK7kVprm8ACOEGQrcqsq2CwKj5X1nmxW0Iy2lSBMH3kcfh2TjeJqI0cEq4lXh0ZrweC7/ceq/OsG9NEsAkBi3lo2cpYU+58l2MXYfvEIxOws95sco+DdCXJJpvK4NQw0nzFwJ8XcZq4vQNCa9oiStO5oQsu+VBNQMd8c9xwNcJu2jBLNzE65XHtHqFBc8wyoiH9fsmO4g7b/+LLuAB3DjkukKaxhl9+/11Lm573bB+un+jBHc9XAIv8Fx0pzaLIZaJnNsssjk0WNPTQS7Xj3STSVcRTT67KX7R8yVA5SCseQ6dmExfVdqhQbP8BMwYGjmKiXkHLmmBZd6+Ji/zrzL1OYro3QjmKkufhoCoTYm5Xd5IZwj/N+nM2jL8ydqXjfDA4XQigL9zDhJ3pV85zt0i0JHa3PJqFy/jB9W4ofCD8/zLaOffoOX7SSrYcupfVIxd8vY+QD6ajxF7XZQndoyWdHF1sp7JO+MSe29EfYGCLr/qeLvJVaYmBlsh08ixHnEgBfb3A
DKIM-Signature: a=rsa-sha256; bh=/wKmsg/nEJZPdypSml8HlAMDHYG2kKLM2nr8iqhWcjY=;
 c=relaxed/relaxed; d=3mdeb.com; h=From; s=ovhmo3617313-selector1;
 t=1796626223; v=1;
 b=CZkurOyfR5uLBCwgPBODBShOKx8OT9cgkS4jopz2v22eXOXzFZScXmcqQG4eLzKWKMuZwTCx
 7I5/YwuO3FUng0vgetWio/g8AOQo86YSYTcf1ap11FXytj/eKVsS+lcTmpOGXYlMvsV/HvlbPPA
 0yPLnz1pMPPAck3bnI4grJKQFaWPcN0pmcIPibrMYPCoggRpV3uRdTho6EKCCVebwZg6m5tskHJ
 EllHRXNsaUOdKhcBHWCHIAW6u9n8jD0bp4B3sGfrAAV+XnaceNhMx9l6o7SEM+Jb15GTqimCpxq
 Ra1DvpUm52OeG3fMhMm5XbJcFaNIlFMUtocZ46Qq5A2TA==

Hello Ilpo,

Thank you for the review. I've addressed your comments to patches 2/3
and 3/3 in v5.

> Is it legal to have a non-monotonous curve? Should driver ensure it?

The firmware rejects non-monotonic curves on commit (CFCV),
and dasharo_curve_point_store() returns -EINVAL in such case.
I believe a driver-side check would be redundant. I'd be happy to add it
if you prefer so.

Link to v5: https://lore.kernel.org/platform-driver-x86/20261207064819.1981211-1-filip.golas@3mdeb.com/

Thanks,
Filip
