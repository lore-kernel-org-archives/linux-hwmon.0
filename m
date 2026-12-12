Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797095100;
	b=T4MUrZvVrW8bRrz40WkRNuRLtd4ntY+6Ed9qJ9VzT6C8qKceh+PbcIAH+EhYan1NSlJK
	 4E73PnLsGx7tW8CuJ0ErYwcCNynMamwMJIy7/RVT/I58lb5HW4/HoSG9+4N8p8rgRDvdC
	 +OW5Dh9S4gTJ0AbrEVoGK7qBs7ZzytPQGMmODGp+PDQCv67/KrF58Bnum3oMK7MeVAgsw
	 sBrIyRAwe//ujL3idhBSC7wmPsJjT65VGrXqwW5pLUl1SKripwQ4GW/s7vadCkaQERXRo
	 YlOVdYT+UtV0UIHBv7JSYsrLGdfB1PwyO4tBkYJgDx0nN62mihGjY50C3+SitUgVkNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=bDjF312DorVUnIKaNhywCwa/D2wwBXvZjTBAOhDAQwQ=;
	b=goH/PXhVcfZehIcgbUgE++SJAQoCO2gbckz2g0chkFrLI9HC0unnQxB1StOAhZEdFm8X
	 eR5yHYkeoKC0jMngW9X92bJkEO+DivN0ZtsCrS3vPtYJRMxHh8To9HHIs2uK6zACAY0Ug
	 sY2K+JBEITtCJkSgo3vyotjhgAMOHiU46ohRpFvKIDAQ4YlhSIDY/+ynp7GLTcezuUq5+
	 2M8VCjJwA4R9h+iF0Hd7UbgiDzTlEdbnjRYkwx9ogjR4P3IiUJkEKm0ImURs6Zd01bofC
	 AsUxuZ7g1X/JLw/eSADKGUUaEPeU5XoMLfX9vyJBEVKEReUZtF2h9qrKoCV64kFokWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e5Vi80qs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D0A6606A334
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 17:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D0A6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e5Vi80qs
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1241831f8f.1
        for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 09:05:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797095099; cv=none;
        d=google.com; s=arc-20260327;
        b=Ayp9bRSLM9D+PExKpeaDcQBquwZ2MQFXntqmtBjYXUFcqYvNenk1m1E8eyIDWyQadg
         pjU7tADj+ahekxWS4upSCC3yjRl42CXFgG5sFFiEtT17QOAp4guEMyn6IxdUYxkTjxyI
         VkPTheGLNHeSD8Ev1TYmYzaDunY7J5IIt/rZzPhH++2Sd4mA6E435IL7BjwNcKnatOdi
         YsdA5QF9nmiv9yjavk8fCU0y3QwX7QwlSaheyvHy3at87jijtkl1IkWQGz4RbfnIX2fq
         h+mF41qjUiB1GaIOoGdNMrYdONJs5HAPrRiSEPP9jJIAMpRpd1mllTaXZxrQM4iTEdye
         4fpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=bDjF312DorVUnIKaNhywCwa/D2wwBXvZjTBAOhDAQwQ=;
        fh=RMsWBsZ6SZ6r9IVm942FKhkB5XsUuU602NFjH0Mdz/0=;
        b=eLF9FATsN81lckzXUqHqCCZzJW7nNQrnwPaw1bQK2azAn93tkxs5uHvy8jwY9KBU82
         exC1e55h5kvaKnc0t3JPhXtmhornhZXzOoyE2imalBR202Cl499AwmDgbON/f8DJIwNZ
         kq2R/JvJzj5fo/2F0mIxVv2iqGEPxhpki2cPB6Ezipx68OzJBcLLneX+fyF4cfUDVv2P
         R0jWqbQLnQbZbudLs0B31S7BYAe1aIoLEHprkyemzYMJ5KczyjK8XLiKMuyo8wB0aKvm
         Ep5oj/vDxsCjkOD/L+cnTA9/eMMNO1CKMVjnwwdrc4bLWGFDdnaTb1dEUCHQKkFirHX7
         d54g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797095099; x=1797699899; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bDjF312DorVUnIKaNhywCwa/D2wwBXvZjTBAOhDAQwQ=;
        b=e5Vi80qsfn7gYTOAkzQ8oolSXU04w1A6/aLZ89x+4mN5HsVaL/qAHa0VZFeQXSP5e/
         /pqTL1jPaRaJ9uLfj8LD+FbfWKhTC6iqtOTdnRHyE5S15Us1sSlJPtGd3iB+SscUPAqg
         TCSNbwMTWXevREoehbN/drtyHnsUcmZUMRym5Ftztstl53oNgvs4I0vI5/8dUnFXreK/
         g/4xDas5Q0R2QE4irwQdVrdXoDbvCe+KsiHh6Hq0CJQr/a3vOMks6Du/AMSOW5Oo0JUv
         zVQbFWUNy7x1dZI1pO0AHp674or8n1zv9XpyJa7q2LhVq+KBVVOsVrbxIvgiaSmH99O1
         nq3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797095099; x=1797699899;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bDjF312DorVUnIKaNhywCwa/D2wwBXvZjTBAOhDAQwQ=;
        b=YZGB/PLlXhpKxFY5U3KzbXbVDZj9WNPhArc+go0Koizae2HOW6G6zpWJ6PvuLoMo0G
         7DKLnCLSKEVsBYpSZpC8+0fdDO6bJVlYMYrWzY8LPCCpHJKm2AiherhgDdeLYZTFKULX
         uSDdGQNCf2cWpd/RmTZQt1EYvzGs/qExyJc9Lot7O+f+KjEImul9Th4pv/Befc6jjMdx
         b3nG2gGYYjEUjXe7lzuO8rG/VB4SDZy0ym9r9zcc4K1LRwIYok+/5ICyTaHlg7vHoCxS
         /1aglQI/MU2v5RIJ7DK6WfAnAOpTjj4bwMkQU/s5Wj1j2MQroyBYEoFj0LRGbkyPQniE
         43oQ==
X-Gm-Message-State: AB4q+uHOec24MOy95fDjcJH+PG9Mnh1xT5TTvyw3Zh5lwWoheQBD6lcs
	ITSxxk5IbCLevMyK3Hv3D9ZUH4NjPmz6GW6svDlU8H3jLFvEKCsitWNtHfjD4BDjxMYCjKwu7o9
	tuEPDAEvimsGWluFOQcybQQ9sNquTUruJiD5cqGDViCra
X-Gm-Gg: AZFdTZdK1AWt3FJ4pgDTI4+DjuThqJAG/9296Nq7hH/fONPqzTwiBTaLr270tS1BD1a
	Xkv8RkQJCdNyDgtWqYbhxCSoB7d1eUdb3mc4sHUqoarFvN+Cls/WUO0+5F6hz1HmgnLYZHkaqjQ
	3dzhBBSS/lPPcxMSx3i6ia8pK/88gmyFHBz99ZxGDpD/vZX3LrkFJy+cLESVCNiXNrWFhm6qSqm
	MVpaobjZo1+83AZ06GAscm49sClZUsWE/NArqlcj8+tI8jDWGAlzTF5jDV6lId2P+KDXKBims88
	rophCJBnsSWHixRwRm+nEK86zWftm0Q3K9mGGwgRQCd5qeS620m3SsW+ikbuojbZOZR82kdDd14
	xcLCbjtfRD8RFhVeWnyt2KGUl1GMn272kciwNvduKDVpHLICPHP4vkUNgNQ==
X-Received: by 2002:a05:6000:15c7:b0:4a6:d298:8328 with SMTP id
 ffacd0b85a97d-4e4e751d34amr3099416f8f.54.1797095098793; Sat, 12 Dec 2026
 09:04:58 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Stanislav Kobolev <anonaboba@gmail.com>
Date: Sat, 12 Dec 2026 19:04:46 +0200
X-Gm-Features: Aa3M54pHtJn9r_Hk3zfHch1sadA9LgZePk9Qch9g5UhAHiacU6i7-nnRP22KJAo
Message-ID: <CAB96pQVmZm-sDma=NsnM9UCJO1tfhTdMXvw+8-pDbC_9YKwo_g@mail.gmail.com>
Subject: [BUG] ASUS FX608JPR: spd5118 returns -ENXIO on s2idle resume
To: linux-hwmon@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

On an ASUS TUF Gaming F16 FX608JPR (firmware FX608JPR.312), spd5118
repeatedly returns -ENXIO during resume from s2idle. I see this on both
stock Arch and CachyOS kernels, including 7.3.6-arch1-1 and
7.3.7-3-cachyos-eac.

In a 14-day journal sample ending 2026-12-12, there were 33 suspend
entries and 32 logged exits. All 32 cycles with an exit logged had an
spd5118 resume failure between entry and exit. The affected device
appeared as 14-0050 or 19-0050. I don't know why one cycle had no exit
logged, and I'm not attributing it to spd5118.

Example from 2026-12-03 (UTC+02:00), on 7.3.5-2-cachyos-eac:

21:36:30 PM: suspend entry (s2idle)
21:36:45 spd5118 14-0050: PM: failed to resume async: error -6
21:36:46 PM: suspend exit

The system resumed in the logged cycles. I haven't checked whether the
SPD temperature sensor remains readable after the error, so the user-
visible impact is unknown. I'm reporting the failed driver callback,
not a memory integrity or stability problem.

Would a before/after read of the SPD hwmon temperature and a resume
trace help distinguish a transient I2C error from the device remaining
unavailable? Is there a specific trace you would like me to capture?

Thanks,
V9EQ
