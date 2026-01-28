import * as THREE from 'three';

const ThreeBackground = {
    mounted() {
        this.initThree();
    },

    updated() {
        // Handle updates if needed
    },

    destroyed() {
        if (this.reqId) {
            cancelAnimationFrame(this.reqId);
        }
        window.removeEventListener('resize', this.onWindowResize);
    },

    initThree() {
        const container = this.el;
        const width = container.clientWidth;
        const height = container.clientHeight;

        // Scene
        const scene = new THREE.Scene();
        scene.background = new THREE.Color(0xf8fafc); // Slate-50 equivalent
        // Add some soft fog
        scene.fog = new THREE.Fog(0xf8fafc, 10, 50);

        // Camera
        const camera = new THREE.PerspectiveCamera(70, width / height, 0.1, 100);
        camera.position.z = 20;

        // Renderer
        const renderer = new THREE.WebGLRenderer({ antialias: true, alpha: true });
        renderer.setSize(width, height);
        renderer.setPixelRatio(window.devicePixelRatio);
        container.appendChild(renderer.domElement);

        // Lighting
        const ambientLight = new THREE.AmbientLight(0xffffff, 0.8);
        scene.add(ambientLight);

        const pointLight = new THREE.PointLight(0x6366f1, 1, 100); // Indigo
        pointLight.position.set(10, 10, 10);
        scene.add(pointLight);

        const pointLight2 = new THREE.PointLight(0x14b8a6, 1, 100); // Teal
        pointLight2.position.set(-10, -10, 10);
        scene.add(pointLight2);

        // Objects - Floating Pastel Spheres
        const geometry = new THREE.IcosahedronGeometry(2, 0);
        const materials = [
            new THREE.MeshStandardMaterial({ color: 0x818cf8, roughness: 0.1, metalness: 0.1 }), // Indigo-400
            new THREE.MeshStandardMaterial({ color: 0x2dd4bf, roughness: 0.1, metalness: 0.1 }), // Teal-400
            new THREE.MeshStandardMaterial({ color: 0xfb7185, roughness: 0.1, metalness: 0.1 }), // Rose-400
        ];

        const spheres = [];
        for (let i = 0; i < 15; i++) {
            const material = materials[Math.floor(Math.random() * materials.length)];
            const mesh = new THREE.Mesh(geometry, material);

            mesh.position.x = (Math.random() - 0.5) * 40;
            mesh.position.y = (Math.random() - 0.5) * 40;
            mesh.position.z = (Math.random() - 0.5) * 20;

            mesh.rotation.x = Math.random() * Math.PI;
            mesh.rotation.y = Math.random() * Math.PI;

            const scale = Math.random() * 1.5 + 0.5;
            mesh.scale.set(scale, scale, scale);

            scene.add(mesh);
            spheres.push({
                mesh,
                speedX: (Math.random() - 0.5) * 0.02,
                speedY: (Math.random() - 0.5) * 0.02,
                rotSpeed: (Math.random() - 0.5) * 0.02
            });
        }

        this.onWindowResize = () => {
            if (!container) return;
            const newWidth = container.clientWidth;
            const newHeight = container.clientHeight;
            camera.aspect = newWidth / newHeight;
            camera.updateProjectionMatrix();
            renderer.setSize(newWidth, newHeight);
        };

        window.addEventListener('resize', this.onWindowResize);

        const animate = () => {
            this.reqId = requestAnimationFrame(animate);

            spheres.forEach(obj => {
                obj.mesh.position.x += obj.speedX;
                obj.mesh.position.y += obj.speedY;
                obj.mesh.rotation.x += obj.rotSpeed;
                obj.mesh.rotation.y += obj.rotSpeed;

                // Simple boundary loop
                if (obj.mesh.position.y > 25) obj.mesh.position.y = -25;
                if (obj.mesh.position.y < -25) obj.mesh.position.y = 25;
                if (obj.mesh.position.x > 30) obj.mesh.position.x = -30;
                if (obj.mesh.position.x < -30) obj.mesh.position.x = 30;
            });

            // Gentle camera movement
            camera.position.x = Math.sin(Date.now() * 0.0002) * 2;
            camera.position.y = Math.cos(Date.now() * 0.0002) * 2;
            camera.lookAt(0, 0, 0);

            renderer.render(scene, camera);
        };

        animate();
    }
};

export default ThreeBackground;
