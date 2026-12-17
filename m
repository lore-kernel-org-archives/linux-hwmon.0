Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536600;
	b=cywVRc/Aw6wvsimQ4e6k+S5zNgH8Wq6B6v8fDcFtlzVkW2aIYHMsyTdLX01UzMfMkBfo
	 4MsID9SqCq5/Owa8yrhz/YXyBhXvRqDQBt2he1yJuGLgJDG4XwtQ+7Ow5MQSnL342As1C
	 jAa5+hpHmAOrqwW6+aVH1axVrXflyI1y0atL26xgTeMpOnh9TlryOs+XQ79kmIfZc3L8p
	 n0/HljXrWERvlWGlizV/YaQ3XtRVoX6kuGN9l1U2fQAYkIWZ5yWHxO3gdkw1gwux1xYp+
	 aRKiK2izigme0RhpwakDb8FSi0/ZyjkNkFcaGDia7UYNDZ+Y+87aeXGwsp+o3nCXRdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+1J79lwmgKpMprpmwx/rgNsMA7aTnqlhhgjwNYbcdJ8=;
	b=R3b8QZlEL3RFSnffrd3B4lt9lnTCtHuls0mlWtOEGLJBcbgJOFRvkn0UbfsDrFf6l+O3
	 AzDF/DEi14FCbWTtWIHr0ULblRrpGYV5ngDEHZ7TKDRVX6YNCl1UNOQowL4qc2q12d922
	 IuPDFBCxQA11vA4sPkCCU8fYiTQfWHEFWILVeXUbxF5d0TRHA8l9wnbAstlYvcq/snKYs
	 pRytBagc3Ns6FZ/ZqX61jb3CMTEBayq55x0O2OPZ/8lIOaoVy0EfWGD+ZUSnUjhcWTv7Z
	 a5b2piOyPKRpcwez5cxvZ5zt+My3dw9siRAlVPIcQeo2LLz+IhNRX3x9f+VywInL/gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dLr/qwLz";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77752606A329
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 19:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77752606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLr/qwLz
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4e8cea62795so626544f8f.0
        for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 11:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536599; x=1798141399; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+1J79lwmgKpMprpmwx/rgNsMA7aTnqlhhgjwNYbcdJ8=;
        b=dLr/qwLzZOdggsRNFoHpG5LpTrUk5SZNFFDrqmOpBs+dBvi47S3/LQI98uED1rLHz6
         taN2CNpWBX3dZkxTZBpkoXrdebKgFEJHoeHC8pIx+PSIxKirat3VwWG1s+P9W9Dot8gz
         kQwIaleAD1AlfypctpgAf+5+lfN2X3l4XvoWV89HQBksxi89ruoifhXF0Vst/lYpES5F
         N3GyUvNG4vJQtmFabTtTcazdv2c4jsglWAtQLlzZXcJJmVLAlS17XIPNQU8hbRqgy70M
         F1EMXbQS9OFrf3R1Oqo21zOM3iPglYAVwrXkNPcgPjv0b2nmga07cyxZc8q+nVvB/unt
         Kc9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536599; x=1798141399;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+1J79lwmgKpMprpmwx/rgNsMA7aTnqlhhgjwNYbcdJ8=;
        b=Rzrt5/cV9AzD53NIXT5RSzJs8o+joYprG2RXFfDnLurQGQYEhl/Te0CoNWHwtQ+P+b
         Fy+a7fYN8M0kviEB3BSHu/v/smSYZf+3Z1nZKeY77zD5iCgw4LMeH2vWdfUe/cqBDtMP
         l9iWWlYi3S6i0nTjYdTQSotie8ggsOMQSIRDmQVamJxmg9X7Cq8ooRrzeEVMh6kQD+Lk
         IRehWkGpZ0253OxHuwtN/o+caGUb1NlQPzxtwM2hT9Ls3kkM/ITL+j9nue/+18/qYjTZ
         awxKaJESR2UZ1EVxVy+t62Dy9WdHOxdPiV74bCBG0f1GDGojAX+hwxh0LS15uv3L33vV
         FRXQ==
X-Forwarded-Encrypted: i=1; AL+hErEcsoYL8Ry/ARUZHhH4PEgzn9D9nfmp7+V52oJcvA4awWAe9Ht1e2Kjq7SQeGUdpn2p2BpfVVMi+cbCTQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGl/DWBtxoHpvIMD6s85z5XGZBX+JeM0LrrITSre08bRZ1eCdHs
	QPOG2JvxlX6s1F+y5eC3JQF0Sc+eQ9eW4H5t36pbD/rP1qPs40XLnleS
X-Gm-Gg: AZFdTZcBBxvNDOelwk8DPVTaYPdi6lv9r0U76bB051yWssem/HNd/SKlx98tscyIJq5
	8HcKDtyiljUDAtT03+qLlHqBLkPwED8AVPhXwhOvWbr5VeDe6VdMzhmNliNqPNJLGvhYxvTCa18
	zYRtM6YY/vlJwq07lkceC7MJF6O4AE/XuvrqGyAcu38FOR/hiRey6SF9PcidhdXQfX3xjqX46+G
	1zKSGNS87lsunGegkL7VVHE/sCFJ1uvtpk80hsGQiuuhrniaBjD4Ri7QCehLum194GkiiN3Mzay
	LdSRV5rfyiDgdjeh3GZ81VRxcw/mZQVxPCCJbOYq0j3oTI6NHjJ7ZtKR6hOey+5VN+moumN5/N1
	DiTvdTLpVrs18cMAE0Sk53iywnBJpa77n1YfeE7JWCEY48Oiaj8T/Z+L0X/IzDE9hHcZB5mmLTa
	In7PSiQepI46eStG8v6y+k8KN917EysYwpFB4WIMJcO3kM3q3H/ELTPW/86o8mxHnpo6sdcozsC
	QaAAIuhBj1hakYheSuxpNavMmqbR1C7f549vxaCvqTj1UBVl7mIaxvzw/CV8BTnHAqRbEC52uWC
	ML3TYDi0dENhTu0wGviulev2sTsUZ8isEBNilO4y+HI9kEuwD1vuNVK7bRzEd8d+0AVYqnF7IMr
	C5z0SJRmRPBOu9h5YB35c85hYNokHgncTFgR8MKaiy6KQU38OW2lMFH9Pm1bNRjGV83bI97c8W6
	CqkuYDs3YfrdNznufa8BCwKwg97zVg5VOoerhvhN+0KeRdjg==
X-Received: by 2002:a05:6000:ac1:b0:4e9:a85b:f00e with SMTP id ffacd0b85a97d-4ec1e238218mr4261470f8f.21.1797536598887;
        Thu, 17 Dec 2026 11:43:18 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm16273088f8f.4.2026.12.17.11.43.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:43:18 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Nikita Dubrovskih <testname142@gmail.com>
Cc: Denis Yakovlev <denis@mfthesun.ru>,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH 0/2] hwmon: (honor-fmi) Add the Huawei MateBook 16s
Date: Thu, 17 Dec 2026 20:43:14 +0100
Message-ID: <20261217194316.20917-1-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fans of the Huawei MateBook 16s (CREF-XX) are read with the same
\GFNS method as the ones of the HONOR FMI-XX, but its firmware needs an
argument of four bytes.  Patch 1 changes the size of the argument, patch 2
adds the model.

This replaces the hwmon support that I had proposed for huawei-wmi [1].

Denis Yakovlev and Eren Özen have tested the four-byte argument on the
DRA-XX and the CREM-WXX9.  Nikita, could you check on the FMI-XX that
patch 1 doesn't change anything there?

The DMI entry conflicts with "hwmon: honor-fmi: add DRA-XX fan support"
from Denis' series [2], which adds its entry at the same place.  I can
rebase when that one is applied.

[1] https://lore.kernel.org/r/20261215232341.2420890-4-christophm30@gmail.com/
[2] https://lore.kernel.org/all/20261216134211.61142-1-denis@mfthesun.ru/

Christoph Müllner (2):
  hwmon: (honor-fmi) Pass a four-byte buffer to \GFNS
  hwmon: (honor-fmi) Add support for the Huawei MateBook 16s

 Documentation/hwmon/honor-fmi.rst |  3 ++-
 drivers/hwmon/Kconfig             |  3 ++-
 drivers/hwmon/honor-fmi.c         | 17 +++++++++++++----
 3 files changed, 17 insertions(+), 6 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1

