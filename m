Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.33.251.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908382;
	b=464pM29cW7b/RM9tnYOu3ODv1cAuXvxT1a6ENgBO2TyXLty5tHV0y4ESmrDXeCPwFp88
	 Iaig3JK5L65w3irVS3dT7PgP1VJo0nXnmmopmwps9ERgakd3DfP0eQ/Drb+QdT1LYoHiG
	 md/gksqoTGVUhFVWLs1jzoRxf7hbyti/wdqZQWKulCJrJvEA42nxHbJCRS+MXOHAynnSt
	 E+bj+1ESTTKq6g+gW5AfnlTCwn5n/eJYL0L0oajZ85BnRF0jamQEEVE1pHdhOrZl49iTm
	 t0syn/Il6P7XE8RS4fZFpL/0qyzdPzeKC1xOXRXI/L7NXBIGHKQ6txjfPNpzZK3o82A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908382;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=72ntpeRkfGSz6CD0z4vOOKEknNGnzT7peRePcHheZZw=;
	b=egHnWk9XeKplq1xcQRfJhgVPXbrATvcQVIfBTLdEbxEzBBvVUUGFvkaaPnMMoodrGJvb
	 UMI+4h1kl+kwZTHgLD3hB0aF6cmbcDevf2FbceetQ8x6G96FbeWN+yCbXoEIKg6yVlctB
	 GAPelqfIpYRuBKEYZN6qM+oMiWqNupp+LsOrWRpIbBoGdCrxAsCsxwZ97Dbf4p8ABCxIw
	 vdermCUDe1zkz6SJKDTzMYieSWTjW9NNFqCMHJGZeK0K+zTxQ/NDrJ7Z6VEYiiSul+6WF
	 MINJXJKHu0vecHV1m4hUl2PdBEVc4yk2QHuvCosZ3lWgxbC1klkT5bdPDCf3CANYsgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=3mdeb.com;
	spf=pass smtp.mailfrom=3mdeb.com;
	dkim=pass header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=e1OhVSFp;
	arc=none smtp.remote-ip=178.33.251.173
Received: from 1.mo576.mail-out.ovh.net (1.mo576.mail-out.ovh.net [178.33.251.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43421606A338
	for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 13:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43421606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=e1OhVSFp
Received: from director1.ghost.mail-out.ovh.net (unknown [10.109.231.96])
	by mo576.mail-out.ovh.net (Postfix) with ESMTP id 4jlY6G4hhkz5y4K
	for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 13:12:54 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-7rw2q (unknown [10.110.0.72])
	by director1.ghost.mail-out.ovh.net (Postfix) with ESMTPS id E9DA5C0F73;
	Thu, 10 Dec 2026 13:12:53 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.96])
	by ghost-submission-7ccd8bbbb6-7rw2q with ESMTPSA
	id PbVOH1WlGms7qS4AFy+lRQ
	(envelope-from <filip.golas@3mdeb.com>); Thu, 10 Dec 2026 13:12:53 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-96R00135c49f3d-ac0d-44af-87c3-4645e30a5ceb,
                    AD663B9FAB5E71DF863D96EEC03FBF91451632FD) smtp.auth=filip.golas@3mdeb.com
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
Subject: Re: [PATCH v5 3/3] platform/x86: dasharo-acpi: Add EC fan curve support
Date: Thu, 10 Dec 2026 14:11:44 +0100
Message-ID: <20261210131144.1885392-1-filip.golas@3mdeb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-253442@kernel.org>
References: <sashiko-outbox-253442@kernel.org>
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
x-ovh-tracer-id: 11913709866463260422
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTGlzxAVDW4H7zDC7uFDwTFcZcA7pv1BGW0kWjjOq1DEfPSZMaBEXhyOzHDMbPH/z+KsUXzZEfaMoHqEiHx3ybl41HWgBnfvcagxtX4xVCpxa0FZ5fu3tmE77myr+HJjVV0IVe1cShVdokxD8oqcZGDPw2VA6XkClULt1vJqLdjXTuI25fScVLHHgpd0Ryta6E8gupCZaa2zT+pB3eCPvX4GsHsYZgh7MS0zRhACcT0aPCJ7mZtmxcA39C5ZJ24igszlDFr5w/f/bN8G3Kskq1tGSfE7yH0HOYeoBY2sbGc4uXNvzLNa2ZVFoDyqVThMz+kiiAGTRXViCSKUlsVeqQYXbwRDMaLgq3UagkrvETnebKOF2AWBA8ROCKzJmGRItNkDhxoH2yCl8gdN+pb7tHOco0OeiOTtpvL6XRZUqgyJZUCE7TVN5Y1rEdTAKOhdcOQBe/3oHPz0Gl24XwOZ6gfO7c8cQTeORIo2kb3xqUEJSExs4gjdyTGyBwqCm+xhlLCFhJlVyXyTF0VvUKNvQmR8jUi3t8fdh07ywRoftdY6XEKpCI2s7NAhuOfCSargz+/hUF4AfgLsP9UluBqzp6kNxs6FPPI7znD2SAyttPlDC/Pnv/Pb5Gq+s9MIZYqZP8UWm662k4ocBckx4H5GNxsH9S07IaSPV2ShLeNrMjLzNA
DKIM-Signature: a=rsa-sha256; bh=72ntpeRkfGSz6CD0z4vOOKEknNGnzT7peRePcHheZZw=;
 c=relaxed/relaxed; d=3mdeb.com; h=From; s=ovhmo3617313-selector1;
 t=1796908374; v=1;
 b=e1OhVSFpY8EbtYK0G2qCQvSDaClw2MR8bFcnlSBvxsTZsXdtoCbODLV3mUOKirpcvRUXF/tO
 nXCGsbKuBt5EIFJ8PxAq3CMrvjwtB9CDp9I6HO7shom0ks0sa4uDNbANkgTQUAvcUa+vi+efv/g
 liDaZDcDxS8SSxCTgUHgXVE+6BbUeSJHYjwH0aOGTxhc0vVqnl2IafU8lk+Vac4GGpJ1U4oW658
 CLsYDiFA1Ig1DMoFBhl18VG6CKOzx4sBWicuw0duohjtc2VgitPP4bi2tv9p5vBx9FCZjfBFrWc
 K9/CH5kqKq6RrbTE7ih6me3yZtmddiG3llZ9N57/hLrqg==

> Does dasharo_curve_point_store() leave a rejected or uncommitted point
> staged in firmware when CFCV fails?

No. When a commit is rejected by the EC it restores the applied curve.

https://github.com/Dasharo/ec/blob/8db1cba8bbeedcdd9583082811a1013695af20b7/src/board/system76/common/fan.c#L94

> Can dasharo_shutdown() race with a concurrent sysfs fan-curve update
> because it calls SFCS without holding hwmon_lock?

Yes. SFCS saves only the curve the EC has already accepted, so it cannot
store an incomplete one, but a write racing with shutdown can miss the
save. I added hwmon_lock to dasharo_shutdown() in v6.
Link to v6: https://lore.kernel.org/all/20261210131035.1884261-1-filip.golas@3mdeb.com/
